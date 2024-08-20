From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: set NIX_LD as session variable
Date: Tue, 20 Aug 2024 16:05:43 +0000
Message-ID: <236465.c2299218407@nixpkgs.nixlore.dev>
In-Reply-To: <236465@nixpkgs.nixlore.dev>
References: <236465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236465#issuecomment-2299218407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under which conditions is this needed?

```
$ ssh yasmin.dos.cit.tum.de -- env | grep NIX_LD
NIX_LD=/run/current-system/sw/share/nix-ld/lib/ld.so
NIX_LD_LIBRARY_PATH=/run/current-system/sw/share/nix-ld/lib
```
