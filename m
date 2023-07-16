From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Sun, 16 Jul 2023 13:26:49 +0000
Message-ID: <242969.rc1264684807@nixpkgs.nixlore.dev>
In-Reply-To: <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1264684807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    black
> +    packaging
> +  ] ++ optional-dependencies.all;
> +
> +  passthru.optional-dependencies = optional-dependencies;
> +
> +  # disable the tests for now until someone can check on a linux machine.
> +  # doCheck = false;

The comment should have been removed before merging
