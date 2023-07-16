From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Sun, 16 Jul 2023 13:28:02 +0000
Message-ID: <242969.rc1264684996@nixpkgs.nixlore.dev>
In-Reply-To: <242969.rc1261115723@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.rc1261115723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1264684996
X-GitHub-Login: SuperSandro2000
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

optional-dependencies shouldn't be included in propagatedBuildInputs because then they are not optional
