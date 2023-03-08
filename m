From: "robintown" <robintown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaeger-*: init at 1.41.0
Date: Wed, 08 Mar 2023 15:33:59 +0000
Message-ID: <210393.rc1129630862@nixpkgs.nixlore.dev>
In-Reply-To: <210393.patch.6f6a1a8d3152@nixpkgs.nixlore.dev>
References: <210393@nixpkgs.nixlore.dev> <210393.patch.6f6a1a8d3152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210393#discussion_r1129630862
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jaeger/default.nix b/pkgs/tools/misc/jaeger/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +        inherit description;
> +        homepage = "https://www.jaegertracing.io";
> +        license = licenses.asl20;
> +        maintainers = with maintainers; [ emilytrau ];
> +      };
> +    };
> +
> +  yarnCache = stdenv.mkDerivation {

This is a little bit of an unusual pattern, so some comments explaining this derivation would be nice
