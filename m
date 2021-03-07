From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sun, 07 Mar 2021 02:52:42 +0000
Message-ID: <115261.rc588962798@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910560@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r588962798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    qt5.full
> +    python37Packages.setuptools
> +    python37Packages.rfc3987
> +    python37Packages.JPype1
> +    python37Packages.pyqt5
> +  ];
> +
> +  doCheck = false;

This probably means the package is broken. The git repo linked on https://pypi.org/project/eddy/ is also 404 and the package did not receive an update since almost 4 years. It should probably not be added to nix.
