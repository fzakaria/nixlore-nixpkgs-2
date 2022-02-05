From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 12:04:56 +0000
Message-ID: <156113.rc800051143@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc799980231@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc799980231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r800051143
X-GitHub-Login: pacien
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

There's even a 0.0.7 now! I amended that to this PR.
