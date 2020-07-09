From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 3.0.1 -> 3.0.2
Date: Thu, 09 Jul 2020 13:15:42 +0000
Message-ID: <92546.rc452208361@nixpkgs.nixlore.dev>
In-Reply-To: <92546.patch.c2e1c9175ff6@nixpkgs.nixlore.dev>
References: <92546@nixpkgs.nixlore.dev> <92546.patch.c2e1c9175ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92546#discussion_r452208361
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -44,7 +44,7 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "tokenizers == 0.8.0-rc4" "tokenizers>=0.8,<0.9"
> +      --replace "tokenizers == 0.8.1.rc1" "tokenizers>=0.8,<0.9"

```suggestion
      --replace "tokenizers == 0.8.1.rc1" "tokenizers"
```
Would unlocking tokenizers altogether make sense?
