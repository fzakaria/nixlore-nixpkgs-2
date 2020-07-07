From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Tue, 07 Jul 2020 16:44:47 +0000
Message-ID: <90695.rc451002602@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#discussion_r451002602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mario/default.nix b/pkgs/development/python-modules/mario/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, poetry2nix, fetchFromGitHub, fetchPypi, buildPythonPackage, cffi }:
> +
> +poetry2nix.mkPoetryApplication rec {

for `python-modules`, you need to use `buildPythonPackage`.

If you just need to just package the application, that can be done outside of `python-modules`. Please refer to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function
