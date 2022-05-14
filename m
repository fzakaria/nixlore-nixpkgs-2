From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Note exta dependencies when built with older Luas
Date: Sat, 14 May 2022 12:14:17 +0000
Message-ID: <172931.c1126704546@nixpkgs.nixlore.dev>
In-Reply-To: <172931@nixpkgs.nixlore.dev>
References: <172931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172931#issuecomment-1126704546
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the various fixes but on master cca7c716c29a15e6653cb3fc4d7e08eacb726993 I get 
```
nix-build -A sile
error: Package ‘lua5.4-lua-zlib-1.2-1’ in /home/teto/nixpkgs3/pkgs/development/lua-modules/generated-packages.nix:1443 is marked as broken, refusing to evaluate.
```
let's try to enable tests. Will try to improve the  testing lua infra on my side
