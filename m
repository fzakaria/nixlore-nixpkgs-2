From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Wed, 23 Jun 2021 12:22:25 +0000
Message-ID: <127823.rc657040458@nixpkgs.nixlore.dev>
In-Reply-To: <127823.rc656987860@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.rc656987860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r657040458
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zdoom/bcc-git.nix b/pkgs/games/zdoom/bcc-git.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation {
> -  name = "doom-bcc-git-0.8.0.2018.01.04";
> +  pname = "doom-bcc-git";
> +  version = "0.8.0.2018.01.04";

could you explain when i should use `unstable`? and why is there not an optional flag for `unstable`?
