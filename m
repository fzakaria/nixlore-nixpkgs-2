From: "French-isotope" <French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.fbtftp: init at 0.4
Date: Sat, 01 May 2021 18:15:28 +0000
Message-ID: <120871.rc624545475@nixpkgs.nixlore.dev>
In-Reply-To: <120871.rc623856428@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev> <120871.rc623856428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871#discussion_r624545475
X-GitHub-Login: French-isotope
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

Hi, thank you for this answer, understood, I will add the comment then.
