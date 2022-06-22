From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 22:00:14 +0000
Message-ID: <178397.rc904273489@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904084666@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904084666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904273489
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    tar --strip-components=2 -xf "$src" --directory=dist \
> +      "TensorRT-${version}/python/tensorrt-${version}-cp${pyVersion}-none-linux_x86_64.whl"
> +  '';
> +
> +  sourceRoot = ".";
> +
> +  runtimeDependencies = [
> +    cudaPackages.tensorrt

Probably not.  Removed.
