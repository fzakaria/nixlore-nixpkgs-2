From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 20:56:34 +0000
Message-ID: <121601.rc626891687@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc626186303@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc626186303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r626891687
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,118 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, makeWrapper
> +, qt4
> +, libudev

Done and good to know. The `dev` output is automatically included for `buildInputs`, so it was a simple change.
