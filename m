From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 16:23:16 +0000
Message-ID: <105709.rc534301190@nixpkgs.nixlore.dev>
In-Reply-To: <105709.r543000052@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.r543000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534301190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textX/default.nix b/pkgs/development/python-modules/textX/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, arpeggio
> +, click
> +, setuptools
> +}:
> +

nit
```suggestion
```
