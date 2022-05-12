From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: disable python 3.10
Date: Thu, 12 May 2022 02:50:19 +0000
Message-ID: <172632.rc870903506@nixpkgs.nixlore.dev>
In-Reply-To: <172632.patch.06b1d5f96c3b@nixpkgs.nixlore.dev>
References: <172632@nixpkgs.nixlore.dev> <172632.patch.06b1d5f96c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172632#discussion_r870903506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -15,6 +17,11 @@
>  buildPythonPackage rec {
>    pname = "aioimaplib";
>    version = "0.9.0";
> +  format = "setuptools";
> +
> +  # Check https://github.com/bamthomas/aioimaplib/issues/75

To make editorconfig happy:
```suggestion
  # Check https://github.com/bamthomas/aioimaplib/issues/75
```
