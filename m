From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsfs: init at 0.7.1
Date: Wed, 25 Nov 2020 01:24:31 +0000
Message-ID: <102473.rc530048278@nixpkgs.nixlore.dev>
In-Reply-To: <102473.patch.04b394a20c29@nixpkgs.nixlore.dev>
References: <102473@nixpkgs.nixlore.dev> <102473.patch.04b394a20c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102473#discussion_r530048278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Pythonic file-system for Google Cloud Storage";
> +    homepage = "https://github.com/dask/gcsfs";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ evax ];
> +    platforms = platforms.all;

This is already set by buildPythonPackage.
