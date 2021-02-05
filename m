From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 11:14:00 +0000
Message-ID: <112010.rc570895075@nixpkgs.nixlore.dev>
In-Reply-To: <112010.patch.d6e20751abba@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev> <112010.patch.d6e20751abba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#discussion_r570895075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/slurm-exporter.nix b/pkgs/servers/monitoring/prometheus/slurm-exporter.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoPackage, fetchFromGitHub, nixosTests }:
> +
> +buildGoPackage rec {

Please use buildGoModule.
