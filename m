From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 18 Jan 2021 11:28:13 +0000
Message-ID: <106696.rc559499568@nixpkgs.nixlore.dev>
In-Reply-To: <106696.rc541450448@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.rc541450448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r559499568
X-GitHub-Login: SuperSandro2000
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

Please add yourself anyway because I can't merge packages without maintainers.
