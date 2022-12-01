From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server-hibernation: init at 2.4.10
Date: Thu, 01 Dec 2022 11:09:54 +0000
Message-ID: <203701.rc1036982115@nixpkgs.nixlore.dev>
In-Reply-To: <203701.patch.0f362f6cc058@nixpkgs.nixlore.dev>
References: <203701@nixpkgs.nixlore.dev> <203701.patch.0f362f6cc058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203701#discussion_r1036982115
X-GitHub-Login: muscaln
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

Latest tagged version on github repo is [2.4.9](https://github.com/gekware/minecraft-server-hibernation/tree/v2.4.9)
