From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-glib: fix build issue on clang 11
Date: Wed, 10 Feb 2021 06:57:02 +0000
Message-ID: <112615.rc573488466@nixpkgs.nixlore.dev>
In-Reply-To: <112615.patch.8b31cb4e70b1@nixpkgs.nixlore.dev>
References: <112615@nixpkgs.nixlore.dev> <112615.patch.8b31cb4e70b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112615#discussion_r573488466
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -13,6 +13,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "0ixwyis47v5bkx6h8a1iqlw3638cxcv57ivxv4gw2gaig51my33j";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # included in next release (> 1.4.4)
    (fetchpatch {
```
