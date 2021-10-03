From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: 5.15.5 -> 5.15.6
Date: Sun, 03 Oct 2021 12:12:31 +0000
Message-ID: <140330.rc720819355@nixpkgs.nixlore.dev>
In-Reply-To: <140330.rc720743228@nixpkgs.nixlore.dev>
References: <140330@nixpkgs.nixlore.dev> <140330.rc720743228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140330#discussion_r720819355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -45,35 +45,36 @@ let
> [...]
>            inherit rev branchName;
>            fetchSubmodules = true;
>            leaveDotGit = true;
>            name = "qtwebengine-${lib.substring 0 7 rev}.tar.gz";
>            postFetch = ''
>              # remove submodule .git directory
> -            rm -rf $out/src/3rdparty/.git
> +            rm -rf "$out/src/3rdparty/.git"

At least I am consistent.
