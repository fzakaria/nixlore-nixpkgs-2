From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googlefonts.*: init at unstable-2023-07-22
Date: Tue, 01 Aug 2023 15:49:23 +0000
Message-ID: <245363.rc1280839827@nixpkgs.nixlore.dev>
In-Reply-To: <245363.r1557320946@nixpkgs.nixlore.dev>
References: <245363@nixpkgs.nixlore.dev> <245363.r1557320946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245363#discussion_r1280839827
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/googlefonts/default.nix b/pkgs/data/fonts/googlefonts/default.nix
> @@ -0,0 +1,200 @@
> +{ stdenvNoCC
> +, lib
> +, fetchFromGitHub
> +, symlinkJoin
> +}: let
> +  version = "unstable+20230722";

This would be idiomatic:
```suggestion
  version = "unstable-2023-07-22";
```
Should probably also be `git commit --amend`'ed in the commit summary.
