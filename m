From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.21.0 -> 2.22.0
Date: Tue, 03 Oct 2023 15:36:54 +0000
Message-ID: <258454.rc1344317326@nixpkgs.nixlore.dev>
In-Reply-To: <258454@nixpkgs.nixlore.dev>
References: <258454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258454#discussion_r1344317326
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18882,8 +18882,6 @@ with pkgs;
>  
>    black = with python3Packages; toPythonApplication black;
>  
> -  blackfire = callPackage ../development/tools/misc/blackfire { };

It looks that the package can be migrated automatically, so if I don't misread the [manual migration guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines), the migration here is not really encouraged.
