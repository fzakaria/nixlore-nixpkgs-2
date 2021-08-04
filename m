From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 19:24:21 +0000
Message-ID: <132589.rc682896604@nixpkgs.nixlore.dev>
In-Reply-To: <132589.rc682676731@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.rc682676731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682896604
X-GitHub-Login: trepetti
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

Thank you, @risicle. @jonringer had [similar advice](https://www.reddit.com/r/NixOS/comments/oxo1wx/including_nonpython_runtime_dependencies_for/h7pofmy/). Will go with the patch.
