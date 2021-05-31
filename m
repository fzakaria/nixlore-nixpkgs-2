From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xtensor-python: init at 0.25.1
Date: Mon, 31 May 2021 09:51:27 +0000
Message-ID: <124278.rc642366274@nixpkgs.nixlore.dev>
In-Reply-To: <124278.patch.db5387368b1c@nixpkgs.nixlore.dev>
References: <124278@nixpkgs.nixlore.dev> <124278.patch.db5387368b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124278#discussion_r642366274
X-GitHub-Login: SuperSandro2000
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

```suggestion
    maintainers = with maintainers; [ lsix ];
```
