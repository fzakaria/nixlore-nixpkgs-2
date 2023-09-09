From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sat, 09 Sep 2023 03:11:19 +0000
Message-ID: <254114.rc1320467815@nixpkgs.nixlore.dev>
In-Reply-To: <254114.patch.0f7de35e2d7d@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.patch.0f7de35e2d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320467815
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    ply
> +    roman
> +    uqbar
> +  ];
> +

Could you please enable tests?
We need to add `pytestCheckHook` to `nativeCheckInputs`.
