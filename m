From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 16 Oct 2023 15:53:19 +0000
Message-ID: <250792.rc1360893552@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1343705770@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1343705770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1360893552
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

I'm not going to block this PR on this issue, but I'll link #208242. I don't really mind either outcome, but it would be good to come to some sort of agreement, so people don't have to go back and forth on this for every PR.
