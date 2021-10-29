From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Fri, 29 Oct 2021 19:12:30 +0000
Message-ID: <143525.rc739475886@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739278145@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739278145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r739475886
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/bin.nix b/pkgs/development/python-modules/pytorch/bin.nix
> @@ -59,6 +59,8 @@ in buildPythonPackage {
>      done
>    '';
>  
> +  dontStrip = true;

When do not strip, it throws the error of `ImportError: libtorch_cuda_cpp.so: ELF load command address/offset not properly aligned`.
