From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Wed, 09 Jun 2021 13:31:06 +0000
Message-ID: <96001.rc648304126@nixpkgs.nixlore.dev>
In-Reply-To: <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r648304126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/src \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/include \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/cpuinfo/deps/clog/include \
> +      -I $PWD/tensorflow/lite/tools/make/downloads/eigen"
> +
> +    make \
> +      -j $NIX_BUILD_CORES \

Maybe we should just add makeflags?
