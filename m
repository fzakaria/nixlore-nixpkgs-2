From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Mon, 27 Feb 2023 17:18:51 +0000
Message-ID: <218621.c1446729789@nixpkgs.nixlore.dev>
In-Reply-To: <218621@nixpkgs.nixlore.dev>
References: <218621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218621#issuecomment-1446729789
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got it, you try to use `callPackage ./pkgs/tools/security/cosign/default.nix { }` directly so you are missing the part where we get PCSC: [`b0c4b7f`/pkgs/top-level/all-packages.nix#L3080-L3082](https://github.com/NixOS/nixpkgs/blob/b0c4b7f933783a9af1664c834b4c732688111b73/pkgs/top-level/all-packages.nix#L3080-L3082)
> 
> Depending what you are trying to achieve something like `nix-build -A cosign` might be enough.

yeah, I tried `nix-build $NIXPKGS -A cosign` and it worked, thanks for the guidance!
