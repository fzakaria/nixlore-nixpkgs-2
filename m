From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:03:11 +0000
Message-ID: <124181.rc638077418@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637810967@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637810967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638077418
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
> @@ -0,0 +1,15 @@
> +{ config, lib, pkgs, sdrplay, ... }:
> +with lib;
> +{
> +  options.services.sdrplay_api = {

I changed the name according to your suggestion.
