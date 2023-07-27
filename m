From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hheretic: init at 0.2.3
Date: Thu, 27 Jul 2023 01:02:07 +0000
Message-ID: <245626.rc1275621433@nixpkgs.nixlore.dev>
In-Reply-To: <245626.patch.8aaa5716419f@nixpkgs.nixlore.dev>
References: <245626@nixpkgs.nixlore.dev> <245626.patch.8aaa5716419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245626#discussion_r1275621433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hhexen/default.nix b/pkgs/games/hhexen/default.nix
> @@ -1,23 +1,55 @@
> -{ lib, fetchurl, SDL, stdenv }:
> +{ lib
> +, fetchFromGitHub
> +, SDL
> +, SDL_mixer
> +, automake

Same as before
