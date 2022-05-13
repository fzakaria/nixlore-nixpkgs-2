From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: Rename scribus{,Unstable} -> scribus{_1_4,}
Date: Fri, 13 May 2022 11:53:52 +0000
Message-ID: <172700.rc872318363@nixpkgs.nixlore.dev>
In-Reply-To: <172700.rc871841297@nixpkgs.nixlore.dev>
References: <172700@nixpkgs.nixlore.dev> <172700.rc871841297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172700#discussion_r872318363
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29420,11 +29420,11 @@ with pkgs;
> [...]
>    scli = callPackage ../applications/misc/scli { };
>  
> -  scribus = callPackage ../applications/office/scribus {
> +  scribus_1_4 = callPackage ../applications/office/scribus/1_4.nix {
>      inherit (gnome2) libart_lgpl;
>    };
>  
> -  scribusUnstable = libsForQt5.callPackage ../applications/office/scribus/unstable.nix { };

Yes, I think that's the right way. Thanks.
