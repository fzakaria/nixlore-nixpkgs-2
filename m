From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 21:31:26 +0000
Message-ID: <154026.rc780710352@nixpkgs.nixlore.dev>
In-Reply-To: <154026.patch.e23f5501d6a0@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.patch.e23f5501d6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780710352
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, scipy
> +, python
> +, pytestCheckHook
> +, cython
> +, cbc
> +, bzip2
> +, zlib
> +, pkg-config

Personal preference is to sort these in some order: either in usage order below, or alphabetical.
