From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: add python3.pkgs.matplotlib
Date: Mon, 26 Jun 2023 12:30:35 +0000
Message-ID: <233451.rc1242119392@nixpkgs.nixlore.dev>
In-Reply-To: <233451.patch.169f3a1bbd14@nixpkgs.nixlore.dev>
References: <233451@nixpkgs.nixlore.dev> <233451.patch.169f3a1bbd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233451#discussion_r1242119392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -9,14 +9,11 @@
>  # build-system
>  , pkg-config
>  , pybind11
> -, setuptools

> Yes, I know the 2nd commit has not strictly something to do with this PR but I initially changed the file on a false assumption and moving that to an extra PR is also work. Please just ignore it.

https://github.com/matplotlib/matplotlib/blob/main/pyproject.toml#L7

Should be added to `nativeBuildInputs`. Right now it is likely propagated by setuptools-scm, which isn't ideal.
