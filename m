From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:44:51 +0000
Message-ID: <213222.rc1090150041@nixpkgs.nixlore.dev>
In-Reply-To: <213222.rc1090098673@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.rc1090098673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090150041
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fusesoc/default.nix b/pkgs/development/python-modules/fusesoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +, setuptools-scm
> +}:
> +buildPythonPackage rec {
> +  pname = "fusesoc";
> +  version = "1.12.0";
> +
> +  propagatedBuildInputs = [ edalize pyparsing pyyaml simplesat ipyxact verilog verilator gnumake gcc ];

it should be in `propagatedNativeBuildInputs` or `nativeBuildInputs`
