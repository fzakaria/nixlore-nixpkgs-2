From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 30 Aug 2023 17:12:04 +0000
Message-ID: <251687.rc1310588928@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1310588928
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +        type = types.bool;
> +        default = true;
> +        description = mdDoc ''
> +          Manage cryptpad's nginx configuration.
> +          The virtual hosts are taken from config.services.cryptpad.config's httpUnsafeOrigin and httpSafeOrigin
> +        '';
> +      };
> +      # TODO: allow configure things like api/file domains?

This `TODO` should be removed.
