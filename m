From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.19.1 -> 1.26.0
Date: Thu, 01 Feb 2024 14:53:17 +0000
Message-ID: <260038.rc1474610216@nixpkgs.nixlore.dev>
In-Reply-To: <260038.patch.cbddc00e2179@nixpkgs.nixlore.dev>
References: <260038@nixpkgs.nixlore.dev> <260038.patch.cbddc00e2179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260038#discussion_r1474610216
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "c-ares";
> -  version = "1.19.1";
> +  version = "1.26.0";
>  
>    src = fetchurl {
>      url = "https://c-ares.org/download/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-MhcAOZty7Q4DfQB0xinndB9rLsLdqSlWq+PpZx0+Jo4=";
> +    sha256 = "sha256-vtWMTwKwCQgOvabCRnukaXIqxq679El9xEqD2MYZTlA=";

```suggestion
    hash = "sha256-vtWMTwKwCQgOvabCRnukaXIqxq679El9xEqD2MYZTlA=";
```
