From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Mon, 25 Apr 2022 15:03:10 +0000
Message-ID: <170113.rc857731184@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156221@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857731184
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, ninja
> +, python
> +, scikit-build
> +, pytest
> +, numpy
> +}:
> +
> +stdenv.mkDerivation rec {

@SuperSandro2000 I tested that and from what I could gather there was no mixing. Still, the build failed with python 3.10, hence I added a patch to fix the bug. It all builds  now.
