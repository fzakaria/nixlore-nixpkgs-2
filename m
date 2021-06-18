From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pecan: apply the patch for SQLAlchemy 1.4.x
Date: Fri, 18 Jun 2021 15:22:43 +0000
Message-ID: <127362.rc654517440@nixpkgs.nixlore.dev>
In-Reply-To: <127362.patch.a038f775183f@nixpkgs.nixlore.dev>
References: <127362@nixpkgs.nixlore.dev> <127362.patch.a038f775183f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127362#discussion_r654517440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
> @@ -28,6 +29,14 @@ buildPythonPackage rec {
>      sha256 = "4b2acd6802a04b59e306d0a6ccf37701d24376f4dc044bbbafba3afdf9d3389a";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "Support-SQLAlchemy-1.4x";

```suggestion
      name = "Support-SQLAlchemy-1.4x.patch";
```
