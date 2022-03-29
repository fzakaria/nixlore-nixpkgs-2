From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Tue, 29 Mar 2022 09:13:40 +0000
Message-ID: <165871.rc837245598@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc835916186@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc835916186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r837245598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ion-python/default.nix b/pkgs/development/python-modules/ion-python/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, jsonconversion, six, pytest-runner, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "ion-python";

We take the pip project name and normalize it. So `.` becomes `-`.
