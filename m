From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fakeredis: add patch to support redis<=4.1.0
Date: Wed, 26 Jan 2022 21:14:27 +0000
Message-ID: <156851.rc793053084@nixpkgs.nixlore.dev>
In-Reply-To: <156851.patch.5e9e68e5bbb6@nixpkgs.nixlore.dev>
References: <156851@nixpkgs.nixlore.dev> <156851.patch.5e9e68e5bbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156851#discussion_r793053084
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -19,11 +20,13 @@ buildPythonPackage rec {
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-yb0S5DAzbL0+GJ+uDpHrmZl7k+dtv91u1n+jUtxoTHE=";
> +  src = fetchFromGitHub {
> +    owner = "jamesls";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-P6PUg9SY0Qshlvj+iV1xdrzVLJ9JXUV4cGHUynKO3m0=";

Thanks for switching to the source build!
