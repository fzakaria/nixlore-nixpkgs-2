From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Sat, 24 Oct 2020 13:02:25 +0000
Message-ID: <101547.rc511442451@nixpkgs.nixlore.dev>
In-Reply-To: <101547.patch.aa86d488cf83@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.patch.aa86d488cf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r511442451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6732,6 +6734,8 @@ in {
>  
>    splinter = callPackage ../development/python-modules/splinter { };
>  
> +  spotify-cli-linux = callPackage ../development/python-modules/spotify-cli-linux { };

This package set is for libraries primarily, a cli does not belong here and should move into the top-level
