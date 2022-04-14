From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Thu, 14 Apr 2022 22:43:55 +0000
Message-ID: <168571.rc850866781@nixpkgs.nixlore.dev>
In-Reply-To: <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev> <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571#discussion_r850866781
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -34,10 +38,17 @@ stdenv.mkDerivation rec {
> [...]
> +    # as well as the builders which are ELF binaries for the most part
> +
> +    rm -rf $out/codeql/tools/linux64/java
> +    ln -s ${jdk11} $out/codeql/tools/linux64/java
>  
>      ln -s $out/codeql/codeql $out/bin/
> -  '';
> +    '';

```suggestion
  '';
```
