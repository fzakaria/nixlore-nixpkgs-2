From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Wed, 12 Jul 2023 12:38:00 +0000
Message-ID: <242969.rc1261115723@nixpkgs.nixlore.dev>
In-Reply-To: <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.patch.457bf9524d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1261115723
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    tensorboard
> +    fvcore
> +    iopath
> +    omegaconf
> +    hydra-core
> +    black
> +    packaging
> +  ] ++ optional-dependencies.all;

How does this work? Doesn't look very optional to me
