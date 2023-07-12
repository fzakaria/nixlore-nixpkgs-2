From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Wed, 12 Jul 2023 12:36:30 +0000
Message-ID: <242969.rc1261113991@nixpkgs.nixlore.dev>
In-Reply-To: <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1261113991
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hydra-core
> +    black
> +    packaging
> +  ] ++ optional-dependencies.all;
> +
> +  passthru.optional-dependencies = optional-dependencies;
> +
> +  # disable the tests for now until someone can check on a linux machine.

This doesn't really make sense to me, that's what we have builders for?
