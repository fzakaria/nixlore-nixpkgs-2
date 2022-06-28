From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 08:51:17 +0000
Message-ID: <179387.rc908216640@nixpkgs.nixlore.dev>
In-Reply-To: <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908216640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foliate.nix b/nixos/modules/programs/foliate.nix
> @@ -0,0 +1,117 @@
> +{ lib, pkgs, config, ... }:
> +
> +with lib; {
> +  options.programs.foliate = {
> +    enable = mkEnableOption "Foliate - A simple and modern eBook reader";
> +
> +    footer = {

Those are basically only opinionated theming settings. It would be better to use freeform settings or just let people write into a Multiline string.
