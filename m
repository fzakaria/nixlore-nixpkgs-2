From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:23:19 +0000
Message-ID: <207115.rc1054887816@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.8a68c2bdcc62@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.8a68c2bdcc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054887816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogtag-pki/default.nix b/pkgs/development/python-modules/dogtag-pki/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchPypi, buildPythonPackage, pytest, python3, requests, six }:

```suggestion
{ stdenv, lib, fetchPypi, buildPythonPackage, pytest, requests, six }:
```
This potentially mixes python versions and is strictly forbidden.
