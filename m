From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Wed, 19 Oct 2022 17:13:50 +0000
Message-ID: <164515.rc999738412@nixpkgs.nixlore.dev>
In-Reply-To: <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r999738412
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchPypi
> +, buildPythonApplication
> +, python
> +, iproute2
> +}:
> +
> +buildPythonApplication rec{

```suggestion
buildPythonPackage rec {
```
This is primarily a library.
