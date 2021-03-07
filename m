From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] dependencies of fetchurl are not in the binary cache, causing a lengthy rebuild of coreutils, curl etc
Date: Sun, 07 Mar 2021 15:08:10 +0000
Message-ID: <115299.c792293787@nixpkgs.nixlore.dev>
In-Reply-To: <115299@nixpkgs.nixlore.dev>
References: <115299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115299#issuecomment-792293787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 :facepalm:
On `x86_64-linux` I'm getting a different hash for coreutils.
```
nix-instantiate channel:nixos-unstable -A coreutils
unpacking 'https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz'...
/nix/store/151ql4p9mankmwc618sgrv45s8gyyw7y-coreutils-8.32.drv
```
This derivation is in the cache.

Which system type do you use and did you configure any overlays or package overrides?
