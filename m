From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picard: 2.9.1 -> 2.9.2 + refactor
Date: Tue, 12 Sep 2023 13:34:10 +0000
Message-ID: <254700.rc1323054635@nixpkgs.nixlore.dev>
In-Reply-To: <254700.rc1323048887@nixpkgs.nixlore.dev>
References: <254700@nixpkgs.nixlore.dev> <254700.rc1323048887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254700#discussion_r1323054635
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,9 +1,11 @@
> -{ lib
> +{ fetchFromGitHub
> +, lib
>  , python3Packages

Good to know, thanks!
