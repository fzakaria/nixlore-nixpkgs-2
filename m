From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Thu, 04 May 2023 21:09:14 +0000
Message-ID: <215001.rc1185519064@nixpkgs.nixlore.dev>
In-Reply-To: <215001.rc1178480097@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.rc1178480097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1185519064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fusesoc/default.nix b/pkgs/development/python-modules/fusesoc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, ipyxact
> +, setuptools-scm
> +}:
> +buildPythonPackage rec {
> +  pname = "fusesoc";
> +  version = "1.12.0";
> +
> +  propagatedBuildInputs = [ edalize pyparsing pyyaml simplesat ipyxact verilog verilator gnumake gcc ];

Then propagatedNativeBuildInputs should be used but can we instead patch the code or use a wrapper?
