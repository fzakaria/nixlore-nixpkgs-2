From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 14:55:51 +0000
Message-ID: <249297.rc1296043789@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1296042668@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1296042668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1296043789
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
> @@ -0,0 +1,31 @@
> [...]
> +    };
> +    aarch64-darwin = {
> +      platform = "macosx_11_0_arm64";
> +      hashes = {
> +        cp39 = "sha256-JhYNTOx1UkuNf/63lHXBDry6FQjPnbIB8jU5jKcyX2k=";
> +        cp310 = "sha256-4ltYEYm2OzPBc6D2bQt2dEh6Sz+5m1mMKGGYgQGLSAY=";
> +      };
> +    };

See https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1680769951
Maybe I can just add:

```nix
{
    aarch64-linux = {
      platform = "";
      hashes = {cp39 = ""; cp310 = "";};
    };
}
```
