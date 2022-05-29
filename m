From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automoc4: remove
Date: Sun, 29 May 2022 23:24:45 +0000
Message-ID: <175214.rc884338170@nixpkgs.nixlore.dev>
In-Reply-To: <175214.rc884197193@nixpkgs.nixlore.dev>
References: <175214@nixpkgs.nixlore.dev> <175214.rc884197193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175214#discussion_r884338170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14916,8 +14916,6 @@ with pkgs;
>  
>    automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
>  
> -  automoc4 = callPackage ../development/tools/misc/automoc4 { };
> -

@ajs124 

Everyone benefits from this.

Sometimes people create flakes and overlays around Nixpkgs in order to create and modify its packages. 
If by any reason someone uses a package or expression dependent on `automoc4`, the throw will tell them that automoc was removed from Nixpkgs, and the person can act accordingly.

And the same applies if someone tries to put this package back on Nixpkgs, whether directly or as a dependency of some obscure package (sometimes inadvertently - as it happened with myself).
