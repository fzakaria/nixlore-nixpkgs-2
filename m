From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mdutils: init at 1.4.0
Date: Tue, 26 Jul 2022 07:20:18 +0000
Message-ID: <182634.rc929610800@nixpkgs.nixlore.dev>
In-Reply-To: <182634.patch.c9e81d32fa20@nixpkgs.nixlore.dev>
References: <182634@nixpkgs.nixlore.dev> <182634.patch.c9e81d32fa20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182634#discussion_r929610800
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, buildPythonApplication
> +, fetchPypi
> +}:
> +
> +buildPythonApplication rec {

```suggestion
buildPythonPackage rec {
```
