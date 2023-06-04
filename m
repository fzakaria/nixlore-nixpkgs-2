From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 01:48:20 +0000
Message-ID: <235798.rc1216041206@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216041206
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ mecab setuptools-scm ];
> +
> +  meta = with lib; {
> +    description =
> +      "A Cython MeCab wrapper for fast, pythonic Japanese tokenization and morphological analysis";
> +    homepage = "https://github.com/polm/fugashi";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
