From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Fri, 15 Jan 2021 20:49:19 +0000
Message-ID: <109477.rc558585154@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.577645d09fe5@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.577645d09fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r558585154
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -1,87 +1,34 @@
> [...]
> -
> -  sources = let
> -
> +{ stdenv
> +, fetchurl
> +, unzip
> +, version ? "2.10.4"
> +, sources ?

Adding this here so the user can point to other versions like `beta` or `dev`.
