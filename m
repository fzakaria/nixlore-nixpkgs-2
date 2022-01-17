From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdm: init at 1.12.6
Date: Mon, 17 Jan 2022 14:33:43 +0000
Message-ID: <155371.rc786060827@nixpkgs.nixlore.dev>
In-Reply-To: <155371.r854476267@nixpkgs.nixlore.dev>
References: <155371@nixpkgs.nixlore.dev> <155371.r854476267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155371#discussion_r786060827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mock
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pradyunsg/installer";
> +    description = "A low-level library for installing a Python package from a wheel distribution.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cpcloud ];

you can add me as maintainer here as well. In the future this package will be used as well for bootstrapping the packages set. https://github.com/NixOS/nixpkgs/pull/105714
