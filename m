From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: 8.40 -> 8.5.0
Date: Tue, 23 Mar 2021 09:56:02 +0000
Message-ID: <117318.rc599421764@nixpkgs.nixlore.dev>
In-Reply-To: <117318.rc599263241@nixpkgs.nixlore.dev>
References: <117318@nixpkgs.nixlore.dev> <117318.rc599263241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117318#discussion_r599421764
X-GitHub-Login: SuperSandro2000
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

Yeah, you can do that.
