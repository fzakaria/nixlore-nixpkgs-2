From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 20:26:25 +0000
Message-ID: <169611.rc855566909@nixpkgs.nixlore.dev>
In-Reply-To: <169611.rc855550164@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev> <169611.rc855550164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611#discussion_r855566909
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildPythonPackage, fetchPypi, pythonOlder
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, python3, python3Packages

Thank you for this review! Sorry I am not familiar with buildPythonPackage and don't really understand this suggestion here. Maybe the fixup commit is correct
