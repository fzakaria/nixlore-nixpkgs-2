From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] textual-paint: init at 0.1.0
Date: Sun, 20 Aug 2023 19:39:57 +0000
Message-ID: <249623.rc1299425923@nixpkgs.nixlore.dev>
In-Reply-To: <249623.patch.4eed74534362@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev> <249623.patch.4eed74534362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623#discussion_r1299425923
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ochre/default.nix b/pkgs/development/python-modules/ochre/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    hypothesis
> +  ];

Will this work in `nativeCheckInputs` also?
