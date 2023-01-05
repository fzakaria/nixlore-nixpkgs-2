From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Thu, 05 Jan 2023 00:25:58 +0000
Message-ID: <207420.rc1061990720@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.e7b618f61fb1@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.e7b618f61fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1061990720
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markuppy/default.nix b/pkgs/development/python-modules/markuppy/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchPypi, buildPythonPackage }:

```suggestion
{ lib, fetchPypi, buildPythonPackage }:

```
