From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 14:46:39 +0000
Message-ID: <95885.rc474745110@nixpkgs.nixlore.dev>
In-Reply-To: <95885.r472551904@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev> <95885.r472551904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#discussion_r474745110
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, go, buildGoPackage, fetchFromGitHub, mkYarnPackage }:
> +{ lib, go_1_14, buildGo114Package, fetchFromGitHub, mkYarnPackage }:

Ditto for go_1_14
