From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 20:16:37 +0000
Message-ID: <154193.rc781517931@nixpkgs.nixlore.dev>
In-Reply-To: <154193.rc781272280@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.rc781272280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781517931
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -1,14 +1,16 @@
>  { config, options, pkgs, lib, ... }:
>  
> +with lib;

(Will do after addressing other concerns, as maintaining nice patch order is hard otherwise).
