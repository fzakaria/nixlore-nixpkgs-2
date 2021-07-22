From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] digibyte: 7.17.2 -> 7.17.3
Date: Thu, 22 Jul 2021 08:28:14 +0000
Message-ID: <131007.rc674597690@nixpkgs.nixlore.dev>
In-Reply-To: <131007.r712483358@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev> <131007.r712483358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007#discussion_r674597690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/digibyte.nix b/pkgs/applications/blockchains/digibyte.nix
> @@ -59,6 +47,16 @@ stdenv.mkDerivation rec {
>        "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
>    ];
>  
> +  postInstall = ''
> +    rm $out/bin/test_* && \
> +    rm $out/bin/bench_*

```suggestion
    rm $out/bin/test_* $out/bin/bench_*
```
