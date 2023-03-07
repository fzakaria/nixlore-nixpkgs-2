From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 10:05:45 +0000
Message-ID: <219906.rc1127628013@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127248355@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127248355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127628013
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,82 @@
> [...]
> +            }
> +          '';
> +        description = lib.mdDoc "woodpecker config envrionment variables";
> +      };
> +      user = lib.mkOption {
> +        type = lib.types.str;
> +        default = "woodpecker";
> +        description = lib.mdDoc "service user.";

I used most of the gitea service as template, they also only use two words, if you have a better suggestion would love to hear that. I will capitalize the first word.
