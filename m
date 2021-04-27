From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.meshtastic: init at 1.2.30
Date: Tue, 27 Apr 2021 11:40:19 +0000
Message-ID: <120766.rc621126416@nixpkgs.nixlore.dev>
In-Reply-To: <120766.patch.92d26e18f4ea@nixpkgs.nixlore.dev>
References: <120766@nixpkgs.nixlore.dev> <120766.patch.92d26e18f4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120766#discussion_r621126416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mock
> +    nose
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    # Not support for Python < 3.4
> +    substituteInPlace setup.py --replace "'enum-compat'" ""

Can you fill an upstream PR to include a python version constraint?
