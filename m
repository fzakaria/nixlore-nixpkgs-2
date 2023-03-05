From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Sun, 05 Mar 2023 10:02:20 +0000
Message-ID: <219571.c1455043759@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1455043759
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Costabo1 are you able to share configuration in order to reproduce ?

libliftoff from `nixpkgs` is still at 0.3.0

the 0.5.0 version comes from https://github.com/hyprwm/Hyprland/blob/main/flake.nix#L52

so, while version is not official, its possible that its some interaction between nixos module from flake ( I assume flake builds ) and something from nixpkgs
