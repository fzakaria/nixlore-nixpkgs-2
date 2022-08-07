From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] volatility: 2.6.1 -> unstable-2020-12-12, fix the build
Date: Sun, 07 Aug 2022 14:45:04 +0000
Message-ID: <184782.rc939679072@nixpkgs.nixlore.dev>
In-Reply-To: <184782.patch.8ee9a2c60a2a@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev> <184782.patch.8ee9a2c60a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782#discussion_r939679072
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/volatility/default.nix b/pkgs/tools/security/volatility/default.nix
> @@ -2,23 +2,31 @@
> [...]
>      repo = pname;
> -    rev = version;
> -    sha256 = "1v92allp3cv3akk71kljcwxr27h1k067dsq7j9h8jnlwk9jxh6rf";
> +    rev = "a438e768194a9e05eb4d9ee9338b881c0fa25937";
> +    sha256 = "U/iWPztn47/Tcz/etVduG7V/Nu5Z1jb+i0mutaKr9sM=";
>    };
>  
>    doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "volatility" ];
```
