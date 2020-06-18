From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules: some modules fail to build
Date: Thu, 18 Jun 2020 02:32:54 +0000
Message-ID: <90702.c645732626@nixpkgs.nixlore.dev>
In-Reply-To: <90702@nixpkgs.nixlore.dev>
References: <90702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90702#issuecomment-645732626
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nginxUnstable` builds are below:

```
nginxUnstable/brotli: FAILURE
nginxUnstable/coolkit: OK
nginxUnstable/dav: OK
nginxUnstable/develkit: OK
nginxUnstable/echo: OK
nginxUnstable/fancyindex: OK
nginxUnstable/fastcgi-cache-purge: OK
nginxUnstable/fluentd: FAILURE
nginxUnstable/http_proxy_connect_module_v16: FAILURE
nginxUnstable/ipscrub: OK
nginxUnstable/limit-speed: OK
nginxUnstable/live: FAILURE
nginxUnstable/lua: OK
nginxUnstable/lua-upstream: FAILURE
nginxUnstable/modsecurity: OK
nginxUnstable/modsecurity-nginx: OK
nginxUnstable/moreheaders: OK
nginxUnstable/mpeg-ts: OK
nginxUnstable/naxsi: FAILURE
nginxUnstable/ngx_aws_auth: OK
nginxUnstable/opentracing: OK
nginxUnstable/pagespeed: OK
nginxUnstable/pam: OK
nginxUnstable/pinba: OK
nginxUnstable/push-stream: OK
nginxUnstable/rtmp: OK
nginxUnstable/set-misc: FAILURE
nginxUnstable/shibboleth: OK
nginxUnstable/sla: FAILURE
nginxUnstable/slowfs-cache: OK
nginxUnstable/sorted-querystring: OK
nginxUnstable/statsd: FAILURE
nginxUnstable/stream-sts: OK
nginxUnstable/sts: OK
nginxUnstable/subsFilter: OK
nginxUnstable/sysguard: OK
nginxUnstable/upstream-check: OK
nginxUnstable/upstream-tarantool: OK
nginxUnstable/url: OK
nginxUnstable/video-thumbextractor: OK
nginxUnstable/vts: OK
```

The errors are pretty much the same as those with the stable and mainline builds.
