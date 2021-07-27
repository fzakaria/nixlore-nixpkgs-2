From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aften: apple silicon support
Date: Tue, 27 Jul 2021 12:45:40 +0000
Message-ID: <131666.rc677413312@nixpkgs.nixlore.dev>
In-Reply-To: <131666.patch.99717c1644e0@nixpkgs.nixlore.dev>
References: <131666@nixpkgs.nixlore.dev> <131666.patch.99717c1644e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131666#discussion_r677413312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aften/default.nix b/pkgs/development/libraries/aften/default.nix
> @@ -8,6 +8,11 @@ stdenv.mkDerivation rec {
>      sha256 = "02hc5x9vkgng1v9bzvza9985ifrjd7fjr7nlpvazp4mv6dr89k47";
>    };
>  
> +  patches = [
> +    # Add fallback for missing SIMD functions on ARM

```suggestion
    # Add fallback for missing SIMD functions on ARM
    # source https://github.com/Homebrew/homebrew-core/blob/cad412c7fb4b64925f821fcc9ac5f16a2c40f32d/Formula/aften.rb
```
