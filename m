From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Sun, 21 Aug 2022 12:24:13 +0000
Message-ID: <187509.rc950837521@nixpkgs.nixlore.dev>
In-Reply-To: <187509.rc950691824@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev> <187509.rc950691824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#discussion_r950837521
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/apeloader.nix b/nixos/modules/programs/apeloader.nix
> @@ -0,0 +1,23 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.programs.apeloader;
> +in
> +{
> +  options.programs.apeloader.enable = lib.mkEnableOption
> +    "support for αcτµαlly pδrταblε εxεcµταblε binaries";

I think it can break screen readers and reduce accessibility (because it will be read by nixos-search, etc.).
