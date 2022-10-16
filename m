From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-libzfs: init at 22.2.1
Date: Sun, 16 Oct 2022 21:46:51 +0000
Message-ID: <196295.rc996499381@nixpkgs.nixlore.dev>
In-Reply-To: <196295.patch.b2c1a651fac6@nixpkgs.nixlore.dev>
References: <196295@nixpkgs.nixlore.dev> <196295.patch.b2c1a651fac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196295#discussion_r996499381
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchFromGitHub
> +, cython
> +, zfs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "py-libzfs";
> +  version = "22.2.1";

The latest release seems to be [22.2.4](https://github.com/truenas/py-libzfs/releases/tag/TS-22.02.4).
