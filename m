From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 23 Oct 2020 18:35:34 +0000
Message-ID: <96511.rc511070663@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc510052611@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc510052611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r511070663
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub, pkgs }:
> +
> +buildGoModule rec {
> +  name = "rtl_433-exporter";

Looking at neighboring files, they all use `pname` without the `prometheus-` suffix. Keeping it that way for consistency. Please reopen if you feel strongly about it :-)
