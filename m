From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Duplicity fix b2 backend
Date: Mon, 17 Aug 2020 20:57:39 +0000
Message-ID: <95714.rc471771051@nixpkgs.nixlore.dev>
In-Reply-To: <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
References: <95714@nixpkgs.nixlore.dev> <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95714#discussion_r471771051
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, setuptools_scm

```suggestion
{ stdenv, buildPythonPackage, fetchPypi, isPy27, setuptools_scm
```
