From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: pip: 20.2.4 -> 20.3
Date: Tue, 01 Dec 2020 05:21:52 +0000
Message-ID: <105540.rc533079892@nixpkgs.nixlore.dev>
In-Reply-To: <105540.patch.525fba4019c9@nixpkgs.nixlore.dev>
References: <105540@nixpkgs.nixlore.dev> <105540.patch.525fba4019c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105540#discussion_r533079892
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -16,26 +16,16 @@
> [...]
> +    sha256 = "03kfx8ymqllv5lyngnylqks6h3z04ky29l29kcm2vhpaarkcmrws";
>    };
>  
>    nativeBuildInputs = [ bootstrapped-pip ];
>  
> -  patches = lib.optionals isPy27 [
> -    (fetchpatch {
> -      url = "https://github.com/pypa/pip/commit/94fbb6cf78c267bf7cdf83eeeb2536ad56cfe639.patch";

This patch made it with the 20.3 release:
https://github.com/pypa/pip/pull/8666
