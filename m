From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 22:30:43 +0000
Message-ID: <170113.rc857186705@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156221@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857186705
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

I have no idea of how to do it. Nevertheless, do you insist on using buildPythonPackage? I'd be much happier otherwise.
