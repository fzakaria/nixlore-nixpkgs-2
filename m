From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: init at 0.23.0
Date: Wed, 11 May 2022 19:37:30 +0000
Message-ID: <172545.rc870681765@nixpkgs.nixlore.dev>
In-Reply-To: <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
References: <172545@nixpkgs.nixlore.dev> <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172545#discussion_r870681765
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchgit, pytest, pybind11, numpy }:
> +
> +buildPythonPackage rec {
> +  pname = "ducc0";
> +  version = "0.23.0";
> +  myversion = "0_23_0";
> +
> +  src = fetchgit {

There is [`fetchFromGitLab`](https://nixos.org/manual/nixpkgs/stable/#fetchfromgitlab) could be used here to get the source.
