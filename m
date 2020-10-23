From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 23 Oct 2020 21:12:27 +0000
Message-ID: <96511.rc511157577@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc510052611@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc510052611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r511157577
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub, pkgs }:
> +
> +buildGoModule rec {
> +  name = "rtl_433-exporter";

Oh right, that's fine :+1:
