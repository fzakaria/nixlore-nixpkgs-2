From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Tue, 21 Jun 2022 01:21:31 +0000
Message-ID: <178312.rc902083272@nixpkgs.nixlore.dev>
In-Reply-To: <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r902083272
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscpy/default.nix b/pkgs/development/python-modules/oscpy/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
> +
> +buildPythonPackage rec {
> +  pname = "oscpy";
> +  version = "0.6.0";
> +  src = fetchFromGitHub {

Add a blank line here.
