From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Sat, 01 Jan 2022 13:06:57 +0000
Message-ID: <152756.rc777108323@nixpkgs.nixlore.dev>
In-Reply-To: <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev> <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#discussion_r777108323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, tkinter
> +}:
> +buildPythonPackage rec {
> +  pname = "PySimpleGUI";

pname should match the attribute.
