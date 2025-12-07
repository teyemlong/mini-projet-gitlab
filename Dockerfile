ARG version = "latest"
FROM nginx:${version}

LABEL mainteneur="Robert Teyemlong"
RUN sudo apt-get update && \
    apt-get install -y git && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN rm -rf /user/share/nginx/html/* \
    git clone https://github.com/diranetafen/static-website-example.git  /user/share/nginx/html/

EXPOSE 80

ENTRYPOINT [ "/usr/sbin/nginx", "-g", "daemon off;" ]