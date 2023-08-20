From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] textual-paint: init at 0.1.0
Date: Sun, 20 Aug 2023 19:40:46 +0000
Message-ID: <249623.rc1299426051@nixpkgs.nixlore.dev>
In-Reply-To: <249623.patch.4acb1154a555@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev> <249623.patch.4acb1154a555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623#discussion_r1299426051
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stransi/default.nix b/pkgs/development/python-modules/stransi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    hypothesis
> +  ];

Same question here.
