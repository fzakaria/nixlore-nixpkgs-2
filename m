From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Thu, 15 Sep 2022 12:00:07 +0000
Message-ID: <189873.rc971895502@nixpkgs.nixlore.dev>
In-Reply-To: <189873.rc967882411@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.rc967882411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r971895502
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2726,6 +2726,8 @@ with pkgs;
>  
>    goku = callPackage ../os-specific/darwin/goku { };
>  
> +  grb = callPackage ../applications/misc/grb { };

I did this + updated my maintainer-list.nix info in another separate commit
