From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xtensor-python: init at 0.25.1
Date: Fri, 18 Jun 2021 12:37:44 +0000
Message-ID: <124278.rc654394826@nixpkgs.nixlore.dev>
In-Reply-To: <124278.rc642366274@nixpkgs.nixlore.dev>
References: <124278@nixpkgs.nixlore.dev> <124278.rc642366274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124278#discussion_r654394826
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    gtest
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/xtensor-stack/xtensor-python";
> +    description = "Python bindings for the xtensor C++ multi-dimensional array library";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers;[ lsix ];

Fixed.
