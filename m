From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 01:40:07 +0000
Message-ID: <96511.rc478784225@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc478772587@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc478772587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r478784225
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix
> @@ -0,0 +1,84 @@
> +{ config, lib, pkgs, options }:

It's not used but it's [passed by Prometheus import](https://github.com/NixOS/nixpkgs/blob/97005a006c7a62aebdd79ccc2b2eb179991465bd/nixos/modules/services/monitoring/prometheus/exporters.nix#L53). Removing it fails the build.
