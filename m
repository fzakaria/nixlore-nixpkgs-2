From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: use buildFHSUserEnvBubblewrap
Date: Wed, 26 Apr 2023 21:27:00 +0000
Message-ID: <187344.rc1178415606@nixpkgs.nixlore.dev>
In-Reply-To: <187344.rc1178355091@nixpkgs.nixlore.dev>
References: <187344@nixpkgs.nixlore.dev> <187344.rc1178355091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187344#discussion_r1178415606
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9817,9 +9817,8 @@ with pkgs;
>    inherit (callPackage ../servers/plik { })
>      plik plikd;
>  
> -  plex = callPackage ../servers/plex {
> -    buildFHSUserEnv = buildFHSUserEnvBubblewrap;

@winterqt I think this was the result of rebasing on top #132963
