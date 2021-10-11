From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Mon, 11 Oct 2021 22:25:19 +0000
Message-ID: <135966.rc726608295@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc726457361@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc726457361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r726608295
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,4 +1,9 @@
> -{ lib, stdenv, fetchurl, nixosTests }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, nixosTests
> +, withDefaultPluginsAndThemes ? true

Not a user, so I'd want to defer to someone else.
