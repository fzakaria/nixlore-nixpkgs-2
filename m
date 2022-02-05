From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 12:15:33 +0000
Message-ID: <156113.rc800051963@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc799980231@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc799980231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r800051963
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "rmfakecloud";
> +  version = "unstable-20220118";

Cheers, can confirm new version also builds.
