From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apcaccess: init at 0.0.13
Date: Thu, 21 Oct 2021 13:04:49 +0000
Message-ID: <142330.rc733654706@nixpkgs.nixlore.dev>
In-Reply-To: <142330.patch.231cfadcd728@nixpkgs.nixlore.dev>
References: <142330@nixpkgs.nixlore.dev> <142330.patch.231cfadcd728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142330#discussion_r733654706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "apcaccess"
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];

This normally is switched.
