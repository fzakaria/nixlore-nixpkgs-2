From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 22.8.0 -> 22.10.0
Date: Mon, 24 Oct 2022 10:40:11 +0000
Message-ID: <194899.rc1003157636@nixpkgs.nixlore.dev>
In-Reply-To: <194899.rc1002596625@nixpkgs.nixlore.dev>
References: <194899@nixpkgs.nixlore.dev> <194899.rc1002596625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194899#discussion_r1003157636
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -21,15 +24,17 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-eS9+tUC6mhfoZWU4cB0+sa/LE047RbcfILJcd6jbfm4=";
> +    hash = "sha256-9RNYjaWZlD4M3k4yzJh56CXVhyDWVXBi0QmMWtgAgOE=";
>    };
>  
> +  format = "pyproject";
> +

Done in https://github.com/NixOS/nixpkgs/pull/194899/commits/2b0bd6c93f83e483441c4a79d8980a7d2fe38105
