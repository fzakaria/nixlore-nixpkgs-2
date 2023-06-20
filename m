From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Tue, 20 Jun 2023 22:49:23 +0000
Message-ID: <235798.rc1235977309@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.e2d726c15172@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.e2d726c15172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1235977309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-srhQDXGgoIMhYuCbyQB3kF4LrODnoOqLbjBQMvhPieY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "wasabi>=0.6.0,<1.0.0" "wasabi"
> +    substituteInPlace setup.cfg \
> +      --replace "wasabi>=0.6.0,<1.0.0" "wasabi"

why do we need to patch both?
