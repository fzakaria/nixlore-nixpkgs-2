From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Mon, 21 Dec 2020 01:18:47 +0000
Message-ID: <101828.rc546466410@nixpkgs.nixlore.dev>
In-Reply-To: <101828.rc546447630@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.rc546447630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r546466410
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.nowrap.de/download/flasm16src.zip";
> +    sha256 = "0n7sqv0b4f3wjfrhlv9d1ynza1chcmnrqxvpp0b3dh68ridnjdxv";
> +  };
> +
> +  unpackPhase = ''
> +    unzip $src

Done.
