From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 13:10:05 +0000
Message-ID: <193502.rc984575672@nixpkgs.nixlore.dev>
In-Reply-To: <193502.patch.466b73d659d7@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev> <193502.patch.466b73d659d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#discussion_r984575672
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-portabled.nix b/nixos/tests/systemd-portabled.nix
> @@ -0,0 +1,51 @@
> +import ./make-test-python.nix ({pkgs, lib, ...}: let

Can you add this to the nixosTests attribute set, too?
