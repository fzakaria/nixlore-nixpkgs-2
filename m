From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Sat, 05 Jun 2021 22:51:28 +0000
Message-ID: <96001.rc646045229@nixpkgs.nixlore.dev>
In-Reply-To: <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r646045229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      -I $PWD/tensorflow/lite/tools/make/downloads/ruy \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/src \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/include \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/deps/clog/include \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/eigen"
> +
> +    ${gnumake}/bin/make \

```suggestion
    make \
```
also make is already part of the stdenv.
