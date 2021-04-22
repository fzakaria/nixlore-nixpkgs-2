From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Thu, 22 Apr 2021 09:56:04 +0000
Message-ID: <119892.rc618257383@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r618257383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +    pytest-vcr
> +  ];
> +
> +  checkPhase = ''
> +    pytest tests

Please use pytestCheckHook which makes changing tests in the future easier.
