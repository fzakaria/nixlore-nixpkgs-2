From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 09:46:49 +0000
Message-ID: <219906.rc1127604409@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127248171@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127248171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127604409
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,82 @@
> [...]
> +      environment = lib.mkOption {
> +        default = {};
> +        type = lib.types.attrsOf lib.types.str;
> +        example = lib.literalExpression
> +          ''
> +            {
> +              WOODPECKER_AGENT_SECRET = "your-shared-secret-goes-here";
> +              WOODPECKER_HOST = "https://woodpecker.example.tld";

changed that
