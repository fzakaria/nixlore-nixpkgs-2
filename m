From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylibdmtx: init at 0.1.9
Date: Sun, 24 Apr 2022 02:00:07 +0000
Message-ID: <153094.rc857053897@nixpkgs.nixlore.dev>
In-Reply-To: <153094.rc791117102@nixpkgs.nixlore.dev>
References: <153094@nixpkgs.nixlore.dev> <153094.rc791117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153094#discussion_r857053897
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibdmtx/default.nix b/pkgs/development/python-modules/pylibdmtx/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pillow
> +, numpy
> +, libdmtx
> +, pkg-config
> +, lib
> +}:
> +
> +buildPythonPackage rec {

added it for grahamc but i don't personally use this package so i'll leave it to grahamc to merge it
