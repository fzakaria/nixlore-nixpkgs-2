From: "serge-belov" <serge-belov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KACST TrueType Arabic fonts
Date: Mon, 25 Apr 2022 23:12:39 +0000
Message-ID: <166166.rc858094075@nixpkgs.nixlore.dev>
In-Reply-To: <166166.rc857186419@nixpkgs.nixlore.dev>
References: <166166@nixpkgs.nixlore.dev> <166166.rc857186419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166166#discussion_r858094075
X-GitHub-Login: serge-belov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kacst/default.nix b/pkgs/data/fonts/kacst/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = "mirror://debian/pool/main/f/fonts-kacst/fonts-kacst_${version}+mry.orig.tar.bz2";
> +    sha256 = "6f2899ce9622314ea426cf8d48849f1cf17302726d73cb683486d5fdf2a23338";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/kacst
> +    cp kacst/*.ttf $out/share/fonts/kacst
> +  '';

@SuperSandro2000 thanks for your feedback, I'll change it.
