From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Tue, 27 Jun 2023 17:58:38 +0000
Message-ID: <239803.rc1244143615@nixpkgs.nixlore.dev>
In-Reply-To: <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1244143615
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix b/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, options }:
> +
> +with lib;

The trend in `nixpkgs` is to remove this from modules.
