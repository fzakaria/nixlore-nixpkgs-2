From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 03:20:27 +0000
Message-ID: <178397.rc903245713@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc902406371@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc902406371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r903245713
X-GitHub-Login: aidalgol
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

Fixed.
