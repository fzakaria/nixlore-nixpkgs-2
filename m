From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Thu, 19 Jan 2023 18:25:46 +0000
Message-ID: <206099.rc1081660522@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071663561@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071663561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1081660522
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.goeland;
> +  tomlFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.goeland = {

I'm having a hard time finding the standard way to warn for this kind of thing. Could you enlighten me please?
