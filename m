From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytorch-lightning: 1.6.5 -> 1.8.0
Date: Wed, 09 Nov 2022 21:34:41 +0000
Message-ID: <198943.rc1018435407@nixpkgs.nixlore.dev>
In-Reply-To: <198943.patch.3545c2848c63@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev> <198943.patch.3545c2848c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943#discussion_r1018435407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightning-lite/default.nix b/pkgs/development/python-modules/lightning-lite/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    fsspec
> +    lightning-utilities
> +    numpy
> +    packaging
> +    torch
> +  ];
> +

what about tests?
