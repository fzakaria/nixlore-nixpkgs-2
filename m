From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sat, 15 May 2021 19:59:24 +0000
Message-ID: <123106.rc632999912@nixpkgs.nixlore.dev>
In-Reply-To: <123106.rc632984233@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev> <123106.rc632984233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106#discussion_r632999912
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -18,16 +18,14 @@ let
> [...]
>    pname = "xcbuild";
>  
> -  # Once a version is released that includes
> -  # https://github.com/facebook/xcbuild/commit/183c087a6484ceaae860c6f7300caf50aea0d710,
> -  # we can stop doing this -pre thing.
> -  version = "0.1.2-pre";
> +  # The project has been archived on github, we build the last available revision
> +  version = "archived";

Is that how it's usually done when a git(hub)-repo is archived?
