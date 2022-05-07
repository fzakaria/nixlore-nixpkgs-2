From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pdfminer: 20220319 -> 20220506
Date: Sat, 07 May 2022 05:06:03 +0000
Message-ID: <171883.rc867304651@nixpkgs.nixlore.dev>
In-Reply-To: <171883.patch.4fa28aadcdd1@nixpkgs.nixlore.dev>
References: <171883@nixpkgs.nixlore.dev> <171883.patch.4fa28aadcdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171883#discussion_r867304651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -83,7 +83,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      # https://github.com/ocrmypdf/OCRmyPDF/issues/933
>      substituteInPlace setup.cfg \
> -      --replace "pdfminer.six!=20200720,>=20191110,<=20211012" "pdfminer.six!=20200720,>=20191110,<=20220319"
> +      --replace "pdfminer.six!=20200720,>=20191110,<=20220319" "pdfminer.six!=20200720,>=20191110,<=20220506"

Why not
```suggestion
      --replace "pdfminer.six!=20200720,>=20191110" "pdfminer.six!=20200720,>=20191110"
```
