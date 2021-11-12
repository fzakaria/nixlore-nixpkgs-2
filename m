From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] follow up to pname+version switch: libs
Date: Fri, 12 Nov 2021 22:07:07 +0000
Message-ID: <145411.rc748612449@nixpkgs.nixlore.dev>
In-Reply-To: <145411.patch.60cef5d908ce@nixpkgs.nixlore.dev>
References: <145411@nixpkgs.nixlore.dev> <145411.patch.60cef5d908ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145411#discussion_r748612449
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -3,64 +3,58 @@
> [...]
>  , mpi
> +, withDoc ? stdenv.cc.isGNU
>  }:
>  
> -with lib;
>  
> -assert stdenv.cc.isClang -> llvmPackages != null;
>  assert elem precision [ "single" "double" "long-double" "quad-precision" ];

```
error: undefined variable 'elem'
```
