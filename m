From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: 0.29.28 -> 0.29.30
Date: Tue, 28 Jun 2022 07:31:34 +0000
Message-ID: <176417.rc908136073@nixpkgs.nixlore.dev>
In-Reply-To: <176417.patch.9a40b19bedee@nixpkgs.nixlore.dev>
References: <176417@nixpkgs.nixlore.dev> <176417.patch.9a40b19bedee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176417#discussion_r908136073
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
