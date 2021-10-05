From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Tue, 05 Oct 2021 18:34:04 +0000
Message-ID: <140650.rc722511427@nixpkgs.nixlore.dev>
In-Reply-To: <140650.patch.f7b39636311d@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.patch.f7b39636311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r722511427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.9.nix b/pkgs/development/tools/parsing/antlr/4.9.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  antlr = stdenv.mkDerivation {
> +    pname = "antlr";
> +    inherit version;
> +
> +    src = fetchurl {
> +      url ="https://www.antlr.org/download/antlr-${version}-complete.jar";

```suggestion
      url = "https://www.antlr.org/download/antlr-${version}-complete.jar";
```
