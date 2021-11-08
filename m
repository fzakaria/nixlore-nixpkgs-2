From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emote: 2.0.0 -> 3.0.3
Date: Mon, 08 Nov 2021 14:22:28 +0000
Message-ID: <145055.rc744770208@nixpkgs.nixlore.dev>
In-Reply-To: <145055.patch.e2df8d459ad8@nixpkgs.nixlore.dev>
References: <145055@nixpkgs.nixlore.dev> <145055.patch.e2df8d459ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145055#discussion_r744770208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pkg-config, pango, cython, AppKit, pytestCheckHook }:
> +buildPythonPackage rec {

```suggestion
{ stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pkg-config, pango, cython, AppKit, pytestCheckHook }:

buildPythonPackage rec {
```
