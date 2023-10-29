From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 29 Oct 2023 22:24:52 +0000
Message-ID: <247766.rc1375524412@nixpkgs.nixlore.dev>
In-Reply-To: <247766.r1703044541@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.r1703044541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1375524412
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
> @@ -40,25 +40,25 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
>  
>    testScript = { nodes, ... }: let
>      # Keep line widths somewhat manageable
> -    user = nodes.machine.config.users.users.alice;
> +    user = nodes.machine.users.users.alice;
>      uid = toString user.uid;
>      bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/${uid}/bus";
> -    gdbus = "${bus} gdbus";

This should also be applied to `gnome-xorg.nix`.
