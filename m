From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mtcnn: init at 0.1.1
Date: Wed, 27 Dec 2023 22:15:14 +0000
Message-ID: <260878.rc1437273327@nixpkgs.nixlore.dev>
In-Reply-To: <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
References: <260878@nixpkgs.nixlore.dev> <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260878#discussion_r1437273327
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, keras
> +}:
> +
> +
> +buildPythonPackage rec {
> +  pname = "mtcnn";
> +  version = "0.1.1";
> +  format = "pyproject";

Should be `pyproject = true;` now (see https://github.com/NixOS/nixpkgs/commit/39c64e232328e09284c766d2b56f2d680e511d41).
