From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Fri, 29 Dec 2023 01:18:28 +0000
Message-ID: <220465.rc1437939319@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1437373546@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1437373546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1437939319
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    djvulibre
> +    ghostscript
> +    packaging
> +  ];
> +
> +  postFixup = ''
> +    rm -rf djvu

I see. Then, please use `preCheck` instead as it is part of checkPhase.
