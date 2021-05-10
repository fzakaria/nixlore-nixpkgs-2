From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 23:10:08 +0000
Message-ID: <122472.rc629739402@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.b7b9680e665f@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.b7b9680e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r629739402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -1,55 +1,69 @@
> [...]
> -}
> +let
> +  baseInterp =
> +    stdenv.mkDerivation {
> +      pname = "tcl";
> +      inherit version;
> +
> +      inherit src;

```suggestion
      inherit version src;
```
