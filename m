From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules: some modules fail to build
Date: Thu, 18 Jun 2020 02:32:34 +0000
Message-ID: <90702.c645732524@nixpkgs.nixlore.dev>
In-Reply-To: <90702@nixpkgs.nixlore.dev>
References: <90702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90702#issuecomment-645732524
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nginxMainline` builds are below:

```
nginxMainline/brotli: FAILURE
nginxMainline/coolkit: OK
nginxMainline/dav: OK
nginxMainline/develkit: OK
nginxMainline/echo: OK
nginxMainline/fancyindex: OK
nginxMainline/fastcgi-cache-purge: OK
nginxMainline/fluentd: FAILURE
nginxMainline/http_proxy_connect_module_v16: FAILURE
nginxMainline/ipscrub: OK
nginxMainline/limit-speed: OK
nginxMainline/live: FAILURE
nginxMainline/lua: OK
nginxMainline/lua-upstream: FAILURE
nginxMainline/modsecurity: OK
nginxMainline/modsecurity-nginx: OK
nginxMainline/moreheaders: OK
nginxMainline/mpeg-ts: OK
nginxMainline/naxsi: FAILURE
nginxMainline/ngx_aws_auth: OK
nginxMainline/opentracing: OK
nginxMainline/pagespeed: OK
nginxMainline/pam: OK
nginxMainline/pinba: OK
nginxMainline/push-stream: OK
nginxMainline/rtmp: OK
nginxMainline/set-misc: FAILURE
nginxMainline/shibboleth: OK
nginxMainline/sla: FAILURE
nginxMainline/slowfs-cache: OK
nginxMainline/sorted-querystring: OK
nginxMainline/statsd: FAILURE
nginxMainline/stream-sts: OK
nginxMainline/sts: OK
nginxMainline/subsFilter: OK
nginxMainline/sysguard: OK
nginxMainline/upstream-check: OK
nginxMainline/upstream-tarantool: OK
nginxMainline/url: OK
nginxMainline/video-thumbextractor: OK
nginxMainline/vts: OK
```

The errors aren't really any different from what I saw with the `nginx` builds.
