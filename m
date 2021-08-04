From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 14:35:03 +0000
Message-ID: <132589.rc682676731@nixpkgs.nixlore.dev>
In-Reply-To: <132589.patch.4a06e559e14c@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.patch.4a06e559e14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682676731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest-pythonpath
> +  ];
> +
> +  checkPhase = ''
> +    py.test pyverilog tests
> +  '';
> +
> +  PYVERILOG_IVERILOG = "${verilog}/bin/iverilog";

Where do we need this? Please export it in the pre phase.
