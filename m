From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Wed, 21 Jul 2021 10:54:52 +0000
Message-ID: <130847.rc673870400@nixpkgs.nixlore.dev>
In-Reply-To: <130847.rc673524153@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.rc673524153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r673870400
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qmk-udev-rules/default.nix b/pkgs/os-specific/linux/qmk-udev-rules/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub }:

Because it's not the way it's being done for other `-udev-rules` I could find on the packages list, and also because the build is completely different (not the same repository, not the same version, etc.)
