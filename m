From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdm: removed
Date: Sat, 28 Nov 2020 20:36:46 +0000
Message-ID: <105136.rc532103936@nixpkgs.nixlore.dev>
In-Reply-To: <105136.patch.9f196de48df0@nixpkgs.nixlore.dev>
References: <105136@nixpkgs.nixlore.dev> <105136.patch.9f196de48df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105136#discussion_r532103936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28562,7 +28562,10 @@ in
>      gcc-armhf-embedded = pkgsCross.armhf-embedded.buildPackages.gcc;
>    };
>  
> -  tdm = callPackage ../games/tdm { };
> +  tdm = throw (
> +    "tdm has been removed because nobody can figure out how to fix OpenAL integration." +

This belongs into aliases.nix.
