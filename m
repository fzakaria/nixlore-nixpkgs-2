From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 21:23:44 +0000
Message-ID: <96552.c683152980@nixpkgs.nixlore.dev>
In-Reply-To: <96552@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#issuecomment-683152980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regardless if I add `librsvg` or `gdk_pixbuf` to buildInputs, it doesn't seem to be collected by `wrapGApps`

```
#! /nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/gk48n21i9fmrp6v4fqv3j2klvf3792xi-neovim-0.4.4/bin'${PATH:+':'}$PATH
export GNVIM_RUNTIME_PATH='/nix/store/nigp3yyc57shhr24qv2295db25gzxmnp-gnvim-unwrapped-0.1.6/share/gnvim/runtime'
export GIO_EXTRA_MODULES='/nix/store/q6c030cihb85dvp1sf4zra3i9mq66c68-dconf-0.36.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/q6c030cihb85dvp1sf4zra3i9mq66c68-dconf-0.36.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
e
```
