From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 7.3.1 -> 7.4.1
Date: Mon, 26 Sep 2022 09:58:03 +0000
Message-ID: <189759.rc979810058@nixpkgs.nixlore.dev>
In-Reply-To: <189759.rc979458710@nixpkgs.nixlore.dev>
References: <189759@nixpkgs.nixlore.dev> <189759.rc979458710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189759#discussion_r979810058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniaudio/default.nix b/pkgs/development/libraries/miniaudio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "miniaudio";
> +    rev = "4d813cfe23c28db165cce6785419fee9d2399766";
> +    sha256 = "sha256-efZLZTmkLtvcysd25olDE/QqunU5YTYwSVmUZXPKGIY=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    touch $out/SRC_ONLY_DERIVATION

Lets not do that. I just didn't double check if it was the right package.
