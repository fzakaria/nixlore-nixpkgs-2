From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: init at 0.6.0
Date: Sun, 16 Jul 2023 22:54:46 +0000
Message-ID: <242969.rc1264759345@nixpkgs.nixlore.dev>
In-Reply-To: <242969.rc1264685032@nixpkgs.nixlore.dev>
References: <242969@nixpkgs.nixlore.dev> <242969.rc1264685032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242969#discussion_r1264759345
X-GitHub-Login: happysalada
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

That's what they seem to think about
```
 ERROR: Could not find a version that satisfies the requirement black (from detectron2) (from versions: none)
       > ERROR: No matching distribution found for black
```
I didn't dig on this one, we could relax the dependency. let me have a look.
