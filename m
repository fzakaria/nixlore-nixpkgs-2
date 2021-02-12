From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: init at 1.2.1
Date: Fri, 12 Feb 2021 15:14:12 +0000
Message-ID: <112603.rc575295066@nixpkgs.nixlore.dev>
In-Reply-To: <112603.patch.1ddc68333b70@nixpkgs.nixlore.dev>
References: <112603@nixpkgs.nixlore.dev> <112603.patch.1ddc68333b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112603#discussion_r575295066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/piston-cli/default.nix b/pkgs/tools/misc/piston-cli/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, python3Packages }:
> +
> +python3Packages.buildPythonPackage rec {

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function
