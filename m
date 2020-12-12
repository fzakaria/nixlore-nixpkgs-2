From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Sat, 12 Dec 2020 00:20:41 +0000
Message-ID: <106696.rc541450448@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.af4f42185f7a@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.af4f42185f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r541450448
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Complex custom class converters for attrs";
> +    homepage = "https://cattrs.readthedocs.io/en/latest/";
> +    changelog = "https://cattrs.readthedocs.io/en/latest/history.html";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

New packages are missing maintainers. I don't use ``apache-airflow``, so I'd prefer not to be the maintainer of its dependencies.
