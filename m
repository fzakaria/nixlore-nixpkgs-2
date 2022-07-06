From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Wed, 06 Jul 2022 03:21:57 +0000
Message-ID: <179932.rc914378825@nixpkgs.nixlore.dev>
In-Reply-To: <179932.rc914082582@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev> <179932.rc914082582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#discussion_r914378825
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nixpacks";
> +  version = "v0.1.7";
> +  doCheck = true;
> +  cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
> +  nativeBuildInputs = [ clippy ];

oh, I really missed these lines!
