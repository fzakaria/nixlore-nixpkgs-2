From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 15:36:22 +0000
Message-ID: <132589.rc682732338@nixpkgs.nixlore.dev>
In-Reply-To: <132589.rc682676467@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.rc682676467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682732338
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    jinja2
> +    ply
> +    verilog
> +  ];
> +
> +  checkInputs = [
> +    pytest

Thank you. Switched to that, but also kept the `pytest-pythonpath` `checkInput` to supress a warning.
