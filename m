From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gasp: init at 0.6.1
Date: Sun, 13 Mar 2022 15:46:10 +0000
Message-ID: <163633.rc825467282@nixpkgs.nixlore.dev>
In-Reply-To: <163633.rc825350878@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev> <163633.rc825350878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633#discussion_r825467282
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder,
> +fetchgit, tkinter, pygame, python3 }:
> +
> +buildPythonPackage rec {
> +  pname = "gasp";
> +  version = "0.6.1";
> +

All these suggestions have been commited. Anything else?
