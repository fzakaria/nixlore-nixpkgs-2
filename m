From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Mon, 02 May 2022 23:00:58 +0000
Message-ID: <171304.rc863247341@nixpkgs.nixlore.dev>
In-Reply-To: <171304.rc863196579@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.rc863196579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r863247341
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/warpd/default.nix b/pkgs/tools/X11/warpd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    libXtst
> +    libX11
> +    libXext
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/man/man1}
> +    install -m644 warpd.1.gz $out/share/man/man1/

OK, change to `installManPage`
