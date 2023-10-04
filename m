From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 13:52:11 +0000
Message-ID: <250792.rc1345835856@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1343705770@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1343705770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345835856
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

Why? ripgrep in Doom shows 23139 usages of `with lib;` in nixpkgs:
![screenshot](https://github.com/NixOS/nixpkgs/assets/25263210/d88bb6e4-765b-44fa-b941-13902ae175c8)
