From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 06:56:50 +0000
Message-ID: <114881.rc588983466@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.a2967199a432@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.a2967199a432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r588983466
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -16,6 +17,13 @@ buildPythonPackage rec {
>      sha256 = "1ckxzch3wk5cg80mppky5jib5z4fzslny3001r5zg4ar1ixbc1w1";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/sagemath/cysignals/commit/08906d8330e6e2a402cfb7e06a5df1c07f655c8e.patch";

```suggestion
      name = "fix-verify_exc_value.patch";
      url = "https://github.com/sagemath/cysignals/commit/08906d8330e6e2a402cfb7e06a5df1c07f655c8e.patch";
```
