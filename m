From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fakeredis: add patch to support redis<=4.1.0
Date: Wed, 26 Jan 2022 21:57:57 +0000
Message-ID: <156851.rc793085310@nixpkgs.nixlore.dev>
In-Reply-To: <156851.rc793053664@nixpkgs.nixlore.dev>
References: <156851@nixpkgs.nixlore.dev> <156851.rc793053664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156851#discussion_r793085310
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -19,11 +20,13 @@ buildPythonPackage rec {
>    version = "1.7.0";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.5";
> +  disabled = pythonOlder "3.7";

`unstable` doesn't support Python 3.6 or 3.5 anymore out-of-the-box thus I can only check if the package build locally on Python 3.7 and above. Also, 3.6 is EOL.
