From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3ipc-autotiling: init at d521cd6
Date: Sun, 21 Jun 2020 20:55:39 +0000
Message-ID: <91244.rc443256012@nixpkgs.nixlore.dev>
In-Reply-To: <91244.patch.d7f9dbfa5197@nixpkgs.nixlore.dev>
References: <91244@nixpkgs.nixlore.dev> <91244.patch.d7f9dbfa5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91244#discussion_r443256012
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "i3ipc-autotiling";
> +  version = "d521cd6d26d0b3aadbd283fe4165235b5df386f2";

the nixpkgs manual says you should use the date as version if upstream does not tag versions.
See https://nixos.org/nixpkgs/manual/#sec-package-naming
