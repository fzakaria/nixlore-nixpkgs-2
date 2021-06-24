From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetpu-compiler: init at 15.0
Date: Thu, 24 Jun 2021 10:35:05 +0000
Message-ID: <127909.rc657829819@nixpkgs.nixlore.dev>
In-Reply-To: <127909.patch.c98d1b514e85@nixpkgs.nixlore.dev>
References: <127909@nixpkgs.nixlore.dev> <127909.patch.c98d1b514e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127909#discussion_r657829819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix b/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $PWD/bin
> +
> +    dpkg -x $src pkg
> +
> +    rm -r pkg/usr/share/lintian
> +
> +    cp pkg/usr/bin/edgetpu_compiler_bin/edgetpu_compiler $PWD/bin
> +    cp -r pkg/usr/share $PWD

```suggestion
    cp pkg/usr/bin/edgetpu_compiler_bin/edgetpu_compiler ./bin
    cp -r pkg/usr/share .
```
