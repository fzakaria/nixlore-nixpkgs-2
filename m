From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 17:03:58 +0000
Message-ID: <135966.rc728276636@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r728276636
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -88,6 +88,7 @@ let
>            type = types.package;
>            default = pkgs.wordpress;
>            defaultText = literalExpression "pkgs.wordpress";
> +          example = literalExpression "pkgs.wordpress.override { withDefaultPluginsAndThemes = false; }";

still need to fix that
