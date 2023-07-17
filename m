From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Mon, 17 Jul 2023 15:02:08 +0000
Message-ID: <242969.rc1265503476@nixpkgs.nixlore.dev>
In-Reply-To: <242969.rc1264685032@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.rc1264685032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1265503476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    cloudpickle
> +    tqdm
> +    tensorboard
> +    fvcore
> +    iopath
> +    omegaconf
> +    hydra-core
> +    black

It is actually required at runtime https://github.com/facebookresearch/detectron2/blob/47d8ed7a1bd999719825f2e8a11d5b2828bc02c4/detectron2/config/lazy.py#L433C1-L436
