From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 03 May 2021 13:40:10 +0000
Message-ID: <109561.rc625092667@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625092667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,160 @@
> [...]
> +            '';
> +          };
> +          private_key = lib.mkOption {
> +            type = lib.types.nullOr lib.types.path;
> +            example = "${workingDir}/matrix_key.pem";
> +            description = ''
> +              The path to the signing private key file, used to sign
> +              requests and events.

What does a value of `null` mean? Should probably be in the description
