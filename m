From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vg: init at 2.0.0
Date: Mon, 11 Sep 2023 01:45:14 +0000
Message-ID: <254437.rc1320916824@nixpkgs.nixlore.dev>
In-Reply-To: <254437.patch.9da9228f98c6@nixpkgs.nixlore.dev>
References: <254437@nixpkgs.nixlore.dev> <254437.patch.9da9228f98c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254437#discussion_r1320916824
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vg/default.nix b/pkgs/development/python-modules/vg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    poetry-core
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +

Could you please enable tests?
You can add pytestCheckHook to nativeCheckInputs.
