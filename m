From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server-hibernation: init at 2.4.10
Date: Thu, 01 Dec 2022 15:31:27 +0000
Message-ID: <203701.rc1037256427@nixpkgs.nixlore.dev>
In-Reply-To: <203701.rc1036982115@nixpkgs.nixlore.dev>
References: <203701@nixpkgs.nixlore.dev> <203701.rc1036982115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203701#discussion_r1037256427
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/minecraft-server-hibernation/default.nix b/pkgs/tools/games/minecraft/minecraft-server-hibernation/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "minecraft-server-hibernation";
> +  version = "2.4.0";

v2.4.9 is marked as a pre-release, but I tested it and everything seems to work fine so I'll update it.
