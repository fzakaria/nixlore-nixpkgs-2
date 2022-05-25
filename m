From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxStable: 1.20.2 -> 1.22.0
Date: Wed, 25 May 2022 13:25:13 +0000
Message-ID: <174448.c1137236038@nixpkgs.nixlore.dev>
In-Reply-To: <174448@nixpkgs.nixlore.dev>
References: <174448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174448#issuecomment-1137236038
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With current variant error build openresty:
```
openresty> checking for PCRE library ... not found
openresty> checking for PCRE library in /usr/local/ ... not found
openresty> checking for PCRE library in /usr/include/pcre/ ... not found
openresty> checking for PCRE library in /usr/pkg/ ... not found
openresty> checking for PCRE library in /opt/local/ ... not found
openresty> ./configure: error: the HTTP rewrite module requires the PCRE library.
openresty> You can either disable the module by using --without-http_rewrite_module
openresty> option, or install the PCRE library into the system, or build the PCRE library
openresty> statically from the source with nginx by using --with-pcre=<path> option.
openresty> ERROR: failed to run command: sh ./configure --prefix=/nix/store/s7fvc08bpa8byknjjwv4gjddp92adi52-openresty-1.19.9.1/nginx \...

```
