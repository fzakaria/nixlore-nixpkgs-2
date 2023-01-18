From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Wed, 18 Jan 2023 14:13:57 +0000
Message-ID: <206099.rc1073589314@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071663561@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071663561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1073589314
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

There is a `password_file` option in goeland. Therefore, setting `settings.email.password_file` works.
