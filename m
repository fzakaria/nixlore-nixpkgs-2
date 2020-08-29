From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 20:58:13 +0000
Message-ID: <96638.rc479689560@nixpkgs.nixlore.dev>
In-Reply-To: <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479689560
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, isPy37, pkgs, buildPythonPackage, fetchPypi, six, py4j }:
> +
> +buildPythonPackage rec {
> +  pname = "databricks-connect";
> +  version = "7.1.0";
> +  sha256 = "996a9d0f271f6c7edbd2d85b2efb6ff4e58d15222e80f87ca17fdbf224e17056";

The pname and version are fine here, but the sha256 would be more normal in the args to fetchPypi
