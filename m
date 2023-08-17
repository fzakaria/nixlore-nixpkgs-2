From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pkg-about: init at 1.0.8
Date: Thu, 17 Aug 2023 08:54:25 +0000
Message-ID: <249527.rc1296893586@nixpkgs.nixlore.dev>
In-Reply-To: <249527.rc1296027047@nixpkgs.nixlore.dev>
References: <249527@nixpkgs.nixlore.dev> <249527.rc1296027047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249527#discussion_r1296893586
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    importlib-resources
> +    packaging
> +    setuptools
> +    tomli
> +  ];
> +

I thought tests were already run automatically, is this not the case?
