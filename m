From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Tue, 18 Jul 2023 21:39:44 +0000
Message-ID: <244197.rc1267329527@nixpkgs.nixlore.dev>
In-Reply-To: <244197.patch.905349064876@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev> <244197.patch.905349064876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#discussion_r1267329527
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
> @@ -0,0 +1,29 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

`with lib;` Is not good practice here see #208242
