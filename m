From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 17 Jan 2022 20:05:28 +0000
Message-ID: <147036.rc786267370@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r786267370
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -991,6 +991,8 @@ with pkgs;
>  
>    amidst = callPackage ../tools/games/minecraft/amidst { };
>  
> +  bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };

Don't do this. Put `python3` as parameter instead and use the normal `callPackage`
