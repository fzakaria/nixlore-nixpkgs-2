From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunnyfetch: init at unstable-2021-05-24
Date: Sat, 29 May 2021 13:38:37 +0000
Message-ID: <124872.rc641939795@nixpkgs.nixlore.dev>
In-Reply-To: <124872.rc641934971@nixpkgs.nixlore.dev>
References: <124872@nixpkgs.nixlore.dev> <124872.rc641934971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124872#discussion_r641939795
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -0,0 +1,27 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "bunnyfetch";
> +  version = "0.2";

fixed in fe753da
