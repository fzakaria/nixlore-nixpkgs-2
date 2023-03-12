From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nimdow: init at 0.7.36
Date: Sun, 12 Mar 2023 15:58:27 +0000
Message-ID: <220706.rc1133280055@nixpkgs.nixlore.dev>
In-Reply-To: <220706.rc1133279713@nixpkgs.nixlore.dev>
References: <220706@nixpkgs.nixlore.dev> <220706.rc1133279713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220706#discussion_r1133280055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/nimdow.nix b/nixos/modules/services/x11/window-managers/nimdow.nix
> @@ -0,0 +1,23 @@
> +{ config, lib, pkgs, ... }:

It should also be documented as a new NixOS feature in the release notes (`./nixos/doc/manual/release-notes/rl-2305.section.md`).
