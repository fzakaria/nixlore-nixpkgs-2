From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isbnlib: clarify license
Date: Mon, 12 Apr 2021 19:20:07 +0000
Message-ID: <119230.rc611892291@nixpkgs.nixlore.dev>
In-Reply-To: <119230.rc611729025@nixpkgs.nixlore.dev>
References: <119230@nixpkgs.nixlore.dev> <119230.rc611729025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119230#discussion_r611892291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isbnlib/default.nix b/pkgs/development/python-modules/isbnlib/default.nix
> @@ -27,7 +27,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Extract, clean, transform, hyphenate and metadata for ISBNs";
>      homepage = "https://github.com/xlcnd/isbnlib";
> -    license = licenses.lgpl3;
> +    license = licenses.lgpl3Only;

Oh true, but this file says gpl3Only: https://github.com/xlcnd/isbnlib/blob/dev/LICENSE-LGPL-3.0-only.txt
