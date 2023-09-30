From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moar: 1.17.0 -> 1.17.1
Date: Sat, 30 Sep 2023 11:05:49 +0000
Message-ID: <258162.rc1341945533@nixpkgs.nixlore.dev>
In-Reply-To: <258162@nixpkgs.nixlore.dev>
References: <258162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258162#discussion_r1341945533
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6017,8 +6017,6 @@ with pkgs;
>  
>    mmctl = callPackage ../tools/misc/mmctl { };
>  
> -  moar = callPackage ../tools/misc/moar { };

It looks that the package can be migrated automatically, so if I don't misread the [manual migration guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines), the migration here is not really encouraged.
