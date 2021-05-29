From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunnyfetch: init at unstable-2021-05-24
Date: Sat, 29 May 2021 12:51:17 +0000
Message-ID: <124872.rc641934971@nixpkgs.nixlore.dev>
In-Reply-To: <124872.patch.0885a2d40fe1@nixpkgs.nixlore.dev>
References: <124872@nixpkgs.nixlore.dev> <124872.patch.0885a2d40fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124872#discussion_r641934971
X-GitHub-Login: fabaff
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

The latest release seems to be [0.1.4](https://github.com/Mewyuna/bunnyfetch/releases/tag/v0.1.4). If you want to create a later release, then please use `version = "unstable-2021-05-24";`.
