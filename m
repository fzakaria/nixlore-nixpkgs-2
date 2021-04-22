From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme: rename to meme-image-generator, unstable-2020-05-28 -> 1.0.1
Date: Thu, 22 Apr 2021 00:30:04 +0000
Message-ID: <120079.rc617981237@nixpkgs.nixlore.dev>
In-Reply-To: <120079.patch.6942d609feaf@nixpkgs.nixlore.dev>
References: <120079@nixpkgs.nixlore.dev> <120079.patch.6942d609feaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120079#discussion_r617981237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -421,6 +421,7 @@ mapAliases ({
>    mathics = throw "mathics has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
>    matrique = spectral; # added 2020-01-27
>    mbedtls_1_3 = throw "mbedtls_1_3 is end of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08
> +  meme = throw "meme was renamed to meme-image-generator"; # added 2021-04-21

```suggestion
  meme = meme-image-generator; # added 2021-04-21
```
