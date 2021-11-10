From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx: 1.10.1 -> 1.10.2
Date: Wed, 10 Nov 2021 09:44:25 +0000
Message-ID: <145292.rc746416915@nixpkgs.nixlore.dev>
In-Reply-To: <145292.patch.9b49668324a7@nixpkgs.nixlore.dev>
References: <145292@nixpkgs.nixlore.dev> <145292.patch.9b49668324a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145292#discussion_r746416915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -1,30 +1,32 @@
> [...]
>  buildPythonPackage rec {
>    pname = "onnx";
> -  version = "1.10.1";
> +  version = "1.10.2";
> +  format = "setuptools";
>  
> -  # Python 2 is not supported as of Onnx v1.8
>    disabled = isPy27;

This should ideally be pythonOlder.
