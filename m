From: "t-spr" <t-spr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Mon, 29 May 2023 17:38:37 +0000
Message-ID: <234804.rc1209482232@nixpkgs.nixlore.dev>
In-Reply-To: <234804.rc1209388423@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.rc1209388423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1209482232
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Thanks for the feedback and documentation links, I think I've got it now.
