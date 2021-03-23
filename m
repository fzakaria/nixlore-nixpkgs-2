From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: 8.40 -> 8.5.0
Date: Tue, 23 Mar 2021 04:33:26 +0000
Message-ID: <117318.rc599263241@nixpkgs.nixlore.dev>
In-Reply-To: <117318.patch.f67ff2c2ff3e@nixpkgs.nixlore.dev>
References: <117318@nixpkgs.nixlore.dev> <117318.patch.f67ff2c2ff3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117318#discussion_r599263241
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -1,33 +1,35 @@
> [...]
>    preConfigure = ''
> -      export CUDA_PATH=${cudatoolkit}
> +    export CUDA_PATH=${cudatoolkit}
>    '';
>  
> +  nativeBuildInputs = [
> +    addOpenGLRunpath
> +    cython

is including cython here the right thing to do?
