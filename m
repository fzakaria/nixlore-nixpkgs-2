From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Thu, 22 Oct 2020 10:32:59 +0000
Message-ID: <96511.rc510055587@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc510052611@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc510052611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r510055587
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

Maybe even rename the file and set pname to `prometheus-rtl_433-exporter`, since it is later referred to as that (starting with `all-packages.nix`). But as long as it is consistent in the end, I am fine with the current name as well :)
