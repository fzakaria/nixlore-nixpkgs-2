From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 22:06:54 +0000
Message-ID: <215182.rc1100730550@nixpkgs.nixlore.dev>
In-Reply-To: <215182.patch.d034a585cbd0@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev> <215182.patch.d034a585cbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#discussion_r1100730550
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
> @@ -60,10 +60,10 @@ in
>  
>    teos-watchtower-plugin = rustPlatform.buildRustPackage {
>      pname = "teos-watchtower-plugin";
> -    cargoSha256 = "sha256-xL+DiEfgBYJQ1UJm7LAr1/f34pkU8FRl4Seic8MFAlM=";
> +    cargoSha256 = "sha256-3ke1qTFw/4I5dPLuPjIGp1n2C/eRfPB7A6ErMFfwUzE=)";

typo:
```suggestion
    cargoSha256 = "sha256-3ke1qTFw/4I5dPLuPjIGp1n2C/eRfPB7A6ErMFfwUzE=";
```
