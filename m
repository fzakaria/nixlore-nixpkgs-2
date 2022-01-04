From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:53:23 +0000
Message-ID: <153426.rc778142361@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778136560@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778136560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778142361
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -100,6 +101,15 @@ let
>        ./0090-pipewire-config-template-paths.patch
>        # Place SPA data files in lib output to avoid dependency cycles
>        ./0095-spa-data-dir.patch
> +      # Fix attempt to put system service units into pkgs.systemd.
> +      (fetchurl {

Done.
