From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdcat: 0.22.1 -> 0.22.2
Date: Thu, 07 Jan 2021 18:39:31 +0000
Message-ID: <108694.rc553511677@nixpkgs.nixlore.dev>
In-Reply-To: <108694.patch.70e72558318b@nixpkgs.nixlore.dev>
References: <108694@nixpkgs.nixlore.dev> <108694.patch.70e72558318b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108694#discussion_r553511677
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
> @@ -11,19 +11,19 @@
> [...]
> +    hash = "sha256-i36MYTMkbSuWxxlWUDsyYMay/4Mg7M5jEFhHM60UrkM=";
>    };
>  
>    nativeBuildInputs = [ pkgconfig asciidoctor installShellFiles ];
>    buildInputs = [ openssl ] ++ stdenv.lib.optional stdenv.isDarwin Security;
>  
> -  cargoSha256 = "sha256-LoNm2/6/FgTKp95ETODY39D8Ou+9X+IXIy625YW9AFI=";
> +  cargoSha256 = "sha256-mnDUIJhEGNoh3eq2Vhww1T/tpZh9RP+RxbRsBNrpOzw=";

Just a note (perhaps for future updates): if a SRI hash is used, you can also use `cargoHash`.
