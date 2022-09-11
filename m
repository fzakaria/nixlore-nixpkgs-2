From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Sun, 11 Sep 2022 20:10:56 +0000
Message-ID: <189873.rc967882411@nixpkgs.nixlore.dev>
In-Reply-To: <189873.patch.441730b4e8b1@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.patch.441730b4e8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r967882411
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2726,6 +2726,8 @@ with pkgs;
>  
>    goku = callPackage ../os-specific/darwin/goku { };
>  
> +  grb = callPackage ../applications/misc/grb { };

Split the commit TODO:

- [x] The new package (including this `grb = callPackage ...` line and the new file) should be in a separate commit.
- [x] Each package you have updated should be in its own separate commit.

Otherwise the code is OK.
