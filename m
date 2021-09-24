From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Fri, 24 Sep 2021 18:33:53 +0000
Message-ID: <136513.rc715827435@nixpkgs.nixlore.dev>
In-Reply-To: <136513.rc714732647@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.rc714732647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r715827435
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, mock }:
> +
> +buildPythonPackage rec {
> +  pname = "file-read-backwards";
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    pname = builtins.replaceStrings ["-"] ["_"] pname;

Why?
