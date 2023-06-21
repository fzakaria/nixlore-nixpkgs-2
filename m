From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: mark broken
Date: Wed, 21 Jun 2023 04:08:54 +0000
Message-ID: <238841.rc1236257628@nixpkgs.nixlore.dev>
In-Reply-To: <238841.patch.0e76255e204b@nixpkgs.nixlore.dev>
References: <238841@nixpkgs.nixlore.dev> <238841.patch.0e76255e204b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238841#discussion_r1236257628
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.all;
>      maintainers = [ maintainers.viric ];
> -    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/oxen.x86_64-darwin
> +    # Fails to build on gcc-10 due to booost being built with gcc-12.

```suggestion
    # Fails to build on gcc-10 due to boost being built with gcc-12.
```
