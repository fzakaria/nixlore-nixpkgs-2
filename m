From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Sat, 20 Aug 2022 12:45:28 +0000
Message-ID: <187509.rc950691824@nixpkgs.nixlore.dev>
In-Reply-To: <187509.patch.e6b319bc94a3@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev> <187509.patch.e6b319bc94a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#discussion_r950691824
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

is there a reason to use non-latin alphabet here?
