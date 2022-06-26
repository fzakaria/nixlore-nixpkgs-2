From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: 0.29.28 -> 0.29.30
Date: Sun, 26 Jun 2022 21:37:01 +0000
Message-ID: <179249.rc906873650@nixpkgs.nixlore.dev>
In-Reply-To: <179249.patch.e0f929580d48@nixpkgs.nixlore.dev>
References: <179249@nixpkgs.nixlore.dev> <179249.patch.e0f929580d48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179249#discussion_r906873650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -25,11 +25,11 @@ let
>  
>  in buildPythonPackage rec {
>    pname = "Cython";

```suggestion
  pname = "cython";
```
