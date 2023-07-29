From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: 2.3.0 -> 2.4.0
Date: Sat, 29 Jul 2023 20:23:07 +0000
Message-ID: <246037.rc1278397475@nixpkgs.nixlore.dev>
In-Reply-To: <246037.patch.38a927f1fb77@nixpkgs.nixlore.dev>
References: <246037@nixpkgs.nixlore.dev> <246037.patch.38a927f1fb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246037#discussion_r1278397475
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/default.nix b/pkgs/tools/nix/nixdoc/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo  = "nixdoc";
>      rev = "v${version}";
> -    sha256 = "sha256-8pp6xlmdb3kZ6unTiO4yRruyEZ//GIHZF1k8f4kQr9Q=";
> +    sha256 = "sha256-cEMehtxkqXAar/fDy3CnzsDEAuC1ABBaYqzqVBGnTrs=";
>    };
>  
> -  cargoSha256 = "sha256-k8/+BBMjQCsrgCi33fTdiSukaAZlg6XU3NwXaJdGYVw=";
> +  cargoSha256 = "sha256-QFDHIqXyTWTdqNrLcwWw3plX6EDH/k043nay5opjtws=";

```suggestion
  cargoHash = "sha256-QFDHIqXyTWTdqNrLcwWw3plX6EDH/k043nay5opjtws=";
```
