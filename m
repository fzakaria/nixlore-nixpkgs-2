From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Sun, 02 Jan 2022 21:56:46 +0000
Message-ID: <152069.rc777257756@nixpkgs.nixlore.dev>
In-Reply-To: <152069.r842446933@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.r842446933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r777257756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafdav/default.nix b/pkgs/development/python-modules/seafdav/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, fetchFromGitHub, seafobj, python3Packages, makeWrapper }:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3.pkgs.buildPythonApplication rec {
```
