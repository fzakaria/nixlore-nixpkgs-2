From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspinel: fix build
Date: Thu, 25 Jun 2020 20:55:44 +0000
Message-ID: <90108.rc445833008@nixpkgs.nixlore.dev>
In-Reply-To: <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
References: <90108@nixpkgs.nixlore.dev> <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90108#discussion_r445833008
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
> @@ -1,15 +1,23 @@
> -{ buildPythonPackage, fetchPypi, lib, future, pyserial, ipaddress }:
> +{ lib, buildPythonPackage, fetchFromGitHub

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, isPy27
```
