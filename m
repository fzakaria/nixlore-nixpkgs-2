From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Wed, 27 Oct 2021 19:08:00 +0000
Message-ID: <141858.rc737766508@nixpkgs.nixlore.dev>
In-Reply-To: <141858.rc737754348@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.rc737754348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r737766508
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +let
> +  version = "1.3.1";
> +in buildGoModule {
> +  inherit version;
> +  pname = "kumactl";

Many thank's for review, i think is good now. can you check please?
