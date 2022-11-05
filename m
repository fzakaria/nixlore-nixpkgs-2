From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Sat, 05 Nov 2022 22:14:30 +0000
Message-ID: <199773.rc1014732799@nixpkgs.nixlore.dev>
In-Reply-To: <199773.patch.84e54ce8b6b2@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev> <199773.patch.84e54ce8b6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#discussion_r1014732799
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix b/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix
> @@ -1,36 +1,17 @@
> -{ lib
> -, fetchFromGitHub
> -, fetchpatch
> -, buildGoModule
> -}:
> +{ lib, fetchFromGitHub, fetchpatch, buildGoModule }:

Please don't reformat this. If the patches are obsolete, drop fetchpatch.
