From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 22:07:03 +0000
Message-ID: <179387.rc909035909@nixpkgs.nixlore.dev>
In-Reply-To: <179387.rc908216640@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.rc908216640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r909035909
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

> using multiline strings makes it easy to introduce a syntax error

Many modules have extraConfig and if you paste invalid config into there, the programs will break but with that we only need one option **not** 10 individually ones
