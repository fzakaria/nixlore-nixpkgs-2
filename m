From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Fri, 25 Aug 2023 08:59:05 +0000
Message-ID: <251162.rc1305393326@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1305393326
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
> @@ -0,0 +1,58 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +
> +let
> +  seatd-test = pkgs.writeTextFile {

This looks like what `writeShellScriptBin` is doing already.
https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeText
