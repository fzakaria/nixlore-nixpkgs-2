From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgtool: init at 1.10.0
Date: Sun, 15 Oct 2023 16:17:23 +0000
Message-ID: <258858.rc1359905582@nixpkgs.nixlore.dev>
In-Reply-To: <258858.rc1359081613@nixpkgs.nixlore.dev>
References: <258858@nixpkgs.nixlore.dev> <258858.rc1359081613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258858#discussion_r1359905582
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, cryptography
> +, intelhex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "imgtool";
> +  version = "1.10.0";
> +  format = "setuptools";

Done, `setuptools` added in `nativeDependencies`.
