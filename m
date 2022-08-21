From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcrack: init at 1.2.2
Date: Sun, 21 Aug 2022 13:40:02 +0000
Message-ID: <184063.rc950848130@nixpkgs.nixlore.dev>
In-Reply-To: <184063.r1079675117@nixpkgs.nixlore.dev>
References: <184063@nixpkgs.nixlore.dev> <184063.r1079675117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184063#discussion_r950848130
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/pkcrack/default.nix b/pkgs/tools/archivers/pkcrack/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.unix-ag.uni-kl.de/~conrad/krypto/pkcrack/pkcrack-${version}.tar.gz";
> +    sha256 = "0nl98czd1a6wags3wsr2f43nmbkhyzyi2qrsxp12ld54zy9w2bad";
> +  };
> +
> +  preConfigure = ''
> +    cd src

You could use sourceRoot instead
