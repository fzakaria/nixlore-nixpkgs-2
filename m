From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-libzfs: init at 22.2.1
Date: Mon, 17 Oct 2022 02:06:32 +0000
Message-ID: <196295.rc996556941@nixpkgs.nixlore.dev>
In-Reply-To: <196295.rc996499381@nixpkgs.nixlore.dev>
References: <196295@nixpkgs.nixlore.dev> <196295.rc996499381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196295#discussion_r996556941
X-GitHub-Login: chuangzhu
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

Oh yes, not on the master branch so I didn't noticed that. Seems like they're using gitflow workflow.
