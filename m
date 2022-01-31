From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Mon, 31 Jan 2022 21:29:27 +0000
Message-ID: <157046.rc796079061@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc796071127@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc796071127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r796079061
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,473 @@
> [...]
> +      package = mkPackageOption pkgs "headscale";
> +
> +      user = mkOption {
> +        default = "headscale";
> +        type = types.str;
> +        description = ''
> +          User the headscale server should execute under.
> +        '';

there was a discussion a while back about maybe adding a `mkUserOption`/`mkGroupOption` with such a text. feels like an increasingly good idea to standardize this :)
