From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pdfminer-six: 20220506 -> 20220524
Date: Wed, 25 May 2022 07:03:20 +0000
Message-ID: <174426.rc881289668@nixpkgs.nixlore.dev>
In-Reply-To: <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
References: <174426@nixpkgs.nixlore.dev> <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174426#discussion_r881289668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -83,7 +83,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      # https://github.com/ocrmypdf/OCRmyPDF/issues/933
>      substituteInPlace setup.cfg \
> -      --replace "pdfminer.six!=20200720,>=20191110,<=20220319" "pdfminer.six!=20200720,>=20191110"
> +      --replace "pdfminer.six!=20200720,>=20191110,<=20220506" "pdfminer.six"

Don't change anything in this file please.
The substitution will be made superfluous by #174424 anyway.
