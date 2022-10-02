From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloud-init: fix hostname and resolvconf configuration
Date: Sun, 02 Oct 2022 12:11:00 +0000
Message-ID: <193715.rc985229686@nixpkgs.nixlore.dev>
In-Reply-To: <193715.patch.c38ed12422ee@nixpkgs.nixlore.dev>
References: <193715@nixpkgs.nixlore.dev> <193715.patch.c38ed12422ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193715#discussion_r985229686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -96,19 +103,7 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    "tests/unittests/test_datasource/test_ec2.py"
> -    "tests/unittests/test_datasource/test_exoscale.py"
> -    "tests/unittests/test_datasource/test_gce.py"
> -    "tests/unittests/test_datasource/test_openstack.py"
> -    "tests/unittests/test_datasource/test_scaleway.py"
> -    "tests/unittests/test_ec2_util.py"
> -  ];
> +  disabledTestPaths = [];

```suggestion
```
