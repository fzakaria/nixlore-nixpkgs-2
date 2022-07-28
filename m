From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mdutils: init at 1.4.0
Date: Thu, 28 Jul 2022 09:52:20 +0000
Message-ID: <182634.rc932015882@nixpkgs.nixlore.dev>
In-Reply-To: <182634.rc931733905@nixpkgs.nixlore.dev>
References: <182634@nixpkgs.nixlore.dev> <182634.rc931733905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182634#discussion_r932015882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-regIrMWbGmW574dfojxZFJoivpaqOpN1I6YsqLEp8BM=";
> +  };
> +
> +  checkPhase = ''
> +    python -m unittest discover
> +  '';

> Why?

Pypy's binaries is not called python and previously for python2/3.
