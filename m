From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nfd: init at scm-1
Date: Tue, 09 Aug 2022 21:39:16 +0000
Message-ID: <185715.c1209921341@nixpkgs.nixlore.dev>
In-Reply-To: <185715@nixpkgs.nixlore.dev>
References: <185715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185715#issuecomment-1209921341
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like errors remain
```
nix-build -A lua51Packages.nfd
error: Function called without required argument "maintainers" at /home/teto/nixpkgs3/pkgs/development/lua-modules/nfd/default.nix:1
```
