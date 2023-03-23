From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pnglatex: init at 1.1
Date: Thu, 23 Mar 2023 14:17:32 +0000
Message-ID: <222735.rc1146271314@nixpkgs.nixlore.dev>
In-Reply-To: <222735.rc1146268885@nixpkgs.nixlore.dev>
References: <222735@nixpkgs.nixlore.dev> <222735.rc1146268885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222735#discussion_r1146271314
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pnglatex/default.nix b/pkgs/development/python-modules/pnglatex/default.nix
> @@ -0,0 +1,27 @@
> +{ pkgs, lib, buildPythonPackage, fetchPypi }:

Something like

```suggestion
{ lib, buildPythonPackage, fetchPypi, poppler_utils, netpbm }:
```
