From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multiaddr: init at 0.0.9
Date: Mon, 15 Feb 2021 13:08:47 +0000
Message-ID: <113135.rc576180520@nixpkgs.nixlore.dev>
In-Reply-To: <113135.rc575866470@nixpkgs.nixlore.dev>
References: <113135@nixpkgs.nixlore.dev> <113135.rc575866470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113135#discussion_r576180520
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "multiaddr" ];
> +
> +  meta = with lib; {
> +    description = "Composable and future-proof network addresses";
> +    homepage = "https://github.com/multiformats/py-multiaddr";
> +    license = licenses.mit;

Thank you, I committed your suggestion.
