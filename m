From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Tue, 20 Jun 2023 22:49:47 +0000
Message-ID: <235798.rc1235977498@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1235977498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cd fugashi
> +  '';
> +
> +  pythonImportsCheck = [ "fugashi" ];
> +
> +  meta = with lib; {
> +    description =
> +      "A Cython MeCab wrapper for fast, pythonic Japanese tokenization and morphological analysis";

```suggestion
    description = "A Cython MeCab wrapper for fast, pythonic Japanese tokenization and morphological analysis";
```
