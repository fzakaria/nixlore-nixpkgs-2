From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-kernel: init at 0.1
Date: Sat, 08 Aug 2020 22:04:46 +0000
Message-ID: <94948.rc467508789@nixpkgs.nixlore.dev>
In-Reply-To: <94948.rc467501455@nixpkgs.nixlore.dev>
References: <94948@nixpkgs.nixlore.dev> <94948.rc467501455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94948#discussion_r467508789
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pexpect
> +, notebook
> +, nix
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nix-kernel";
> +  version = "0.1";

done.
