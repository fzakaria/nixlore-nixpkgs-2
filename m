From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-*: 0.15.11 -> 1.0.0
Date: Mon, 31 Jul 2023 14:25:09 +0000
Message-ID: <246186.rc1279378838@nixpkgs.nixlore.dev>
In-Reply-To: <246186.rc1279237602@nixpkgs.nixlore.dev>
References: <246186@nixpkgs.nixlore.dev> <246186.rc1279237602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246186#discussion_r1279378838
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pnpm-lock-export/default.nix b/pkgs/development/web/pnpm-lock-export/default.nix
> @@ -1,16 +1,16 @@
>  { lib, buildNpmPackage, fetchFromGitHub }:
>  buildNpmPackage rec {
>    pname = "pnpm-lock-export";
> -  version = "0.4.0";
> +  version = "0.4.0-post1";
>  
>    src = fetchFromGitHub {
>      owner = "cvent";

Done, though I'll note it's a different branch that's a bit cleaner for a PR: https://github.com/cvent/pnpm-lock-export/pull/9
