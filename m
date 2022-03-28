From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Mon, 28 Mar 2022 22:30:30 +0000
Message-ID: <165871.rc836904520@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc835916186@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc835916186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r836904520
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ion-python/default.nix b/pkgs/development/python-modules/ion-python/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, jsonconversion, six, pytest-runner, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "ion-python";

Is this the convention when the published package is named something like `amazon.ion`?
