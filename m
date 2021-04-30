From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.fbtftp: init at 0.4
Date: Fri, 30 Apr 2021 12:57:21 +0000
Message-ID: <120871.rc623856428@nixpkgs.nixlore.dev>
In-Reply-To: <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev> <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871#discussion_r623856428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +buildPythonPackage rec {
> +  pname = "fbtftp";
> +  version = "0.4";
> +
> +  doCheck = false;

Why did you disable tests?
