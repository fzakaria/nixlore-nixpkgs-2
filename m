From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 08:52:31 +0000
Message-ID: <249297.rc1295586967@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294774235@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294774235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1295586967
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +in buildPythonPackage rec {
> +  pname = "paddleocr";
> +  version = "2.7.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PaddlePaddle";
> +    repo = "PaddleOCR";
> +    rev = "df54a7b4223c64a8480380f618fe95de3b8cf73b";

Does this upgrade to 2.7?
