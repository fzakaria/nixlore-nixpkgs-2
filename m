From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicode-emoji: 12.1 -> 14.0; cldr-common: init at 40.0; ibus: update for Emoji 14
Date: Tue, 29 Mar 2022 23:34:09 +0000
Message-ID: <166160.rc837991482@nixpkgs.nixlore.dev>
In-Reply-To: <166160@nixpkgs.nixlore.dev>
References: <166160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166160#discussion_r837991482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cldr-common/default.nix b/pkgs/data/misc/cldr-common/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenvNoCC
> +, lib
> +, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

If we are just copying files we can also use fetchzip entirely.
