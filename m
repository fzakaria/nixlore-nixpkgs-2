From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 17:01:57 +0000
Message-ID: <99956.rc501874520@nixpkgs.nixlore.dev>
In-Reply-To: <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev> <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#discussion_r501874520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19741,7 +19741,17 @@ in
>  
>    bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker { };
>  
> -  cadence = libsForQt514.callPackage ../applications/audio/cadence { };
> +  cadence = let
> +    # Use Qt 5.15 consistently

5.14
