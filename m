From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Fri, 22 Apr 2022 09:44:21 +0000
Message-ID: <167701.rc856000340@nixpkgs.nixlore.dev>
In-Reply-To: <167701.rc855958225@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.rc855958225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r856000340
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/default.nix b/pkgs/development/libraries/libroadrunner/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      "-DCMAKE_BUILD_TYPE=Release"
> +      "-DBUILD_RR_PLUGINS=ON"
> +      "-DRR_DEPENDENCIES_INSTALL_PREFIX=${roadrunner-deps}"
> +      "-DLLVM_INSTALL_PREFIX=${llvm_13}"
> +      "-DBUILD_TESTS=ON"
> +      "-DBUILD_PYTHON=ON"
> +      "-DSWIG_EXECUTABLE=${swig4}/bin/swig"
> +      "-DPython_ROOT_DIR=${python3}"

It doesnt try to write there
