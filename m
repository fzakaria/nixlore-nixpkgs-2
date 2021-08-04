From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 15:35:46 +0000
Message-ID: <132589.rc682731807@nixpkgs.nixlore.dev>
In-Reply-To: <132589.rc682676297@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.rc682676297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682731807
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "1.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1a74k8r21swmfwvgv4c014y6nbcyl229fspxw89ygsgb0j83xnar";
> +  };
> +
> +  disabled = !isPy3k;

Thanks! Fixed.
