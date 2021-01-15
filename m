From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:39:37 +0000
Message-ID: <109461.rc558426772@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.51d1125f24af@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.51d1125f24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558426772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
> @@ -5,13 +5,15 @@ assert backend == "mcode" || backend == "llvm";
> [...]
>    src = fetchFromGitHub {
> -    owner = "ghdl";
> -    repo = "ghdl";
> -    rev = "v${version}";
> -    sha256 = "0b53yl4im33c1cd4mdyc4ks9cmrpixym17gzchfmplrl22w3l17y";
> +    owner  = "ghdl";
> +    repo   = "ghdl";
> +    rev    = "4868294436574660552ccef50a5b0849559393de";

```suggestion
    owner = "ghdl";
    repo = "ghdl";
    rev = "4868294436574660552ccef50a5b0849559393de";
```
