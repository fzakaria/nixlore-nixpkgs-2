From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Tue, 21 Jun 2022 11:49:44 +0000
Message-ID: <178397.rc902521137@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc902406371@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc902406371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r902521137
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pyVersion
> +}:
> +
> +buildPythonPackage {
> +  pname = "tensorrt";
> +  version = "8.4.0.6";
> +
> +  src = # refet to same file as 'tensorrt' package

@aidalgol  As a baseline, you can access `cudaPackages.tensorrt.src` from here after you've exposed it
