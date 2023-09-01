From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 07:26:45 +0000
Message-ID: <251687.rc1312671535@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310588928@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310588928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1312671535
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

I don't see a `services.cryptpad.config.blockPath`, so I don't quite understand the issue you are describing...
