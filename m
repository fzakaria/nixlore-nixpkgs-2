From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 28 Apr 2023 05:41:24 +0000
Message-ID: <227420.rc1179949351@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1179528739@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1179528739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1179949351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lit/default.nix b/pkgs/development/python-modules/lit/default.nix
> @@ -1,10 +1,14 @@
> -{ lib, python3 }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, python3

Fixed !
