From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 22:49:34 +0000
Message-ID: <179387.rc909061338@nixpkgs.nixlore.dev>
In-Reply-To: <179387.rc908216640@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.rc908216640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r909061338
X-GitHub-Login: kamadorueda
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

@SuperSandro2000 Understood. I just updated the PR in order to remove the individual options and favor the `extraConfig` approach. Thanks again!
