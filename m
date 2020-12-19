From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Sat, 19 Dec 2020 17:48:53 +0000
Message-ID: <106643.c748504027@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-748504027
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reference, the following files have applied the `--mtime="@$SOURCE_DATE_EPOCH" --sort=name` gnutar options:

```
nixos/lib/make-system-tarball.sh
nixos/modules/virtualisation/vagrant-virtualbox-image.nix
pkgs/build-support/build-bazel-package/default.nix
pkgs/build-support/docker/default.nix
pkgs/build-support/release/default.nix
pkgs/build-support/rust/fetchCargoTarball.nix
pkgs/development/libraries/libseccomp/default.nix
pkgs/development/python-modules/setuptools/44.0.nix
pkgs/development/python-modules/setuptools/default.nix
pkgs/stdenv/linux/make-bootstrap-tools.nix
```
