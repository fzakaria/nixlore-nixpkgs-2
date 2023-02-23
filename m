From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubi_reader: init at 0.8.5
Date: Thu, 23 Feb 2023 23:10:35 +0000
Message-ID: <217917.rc1116342165@nixpkgs.nixlore.dev>
In-Reply-To: <217917.patch.847cae697f4c@nixpkgs.nixlore.dev>
References: <217917@nixpkgs.nixlore.dev> <217917.patch.847cae697f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217917#discussion_r1116342165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ubi_reader/default.nix b/pkgs/tools/filesystems/ubi_reader/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonApplication, fetchFromGitHub, python-lzo }:
> +
> +buildPythonApplication rec {
> +  pname = "ubi_reader";
> +  version = "0.8.5";

```suggestion
  version = "0.8.5";
  format = "setuptools";
```
