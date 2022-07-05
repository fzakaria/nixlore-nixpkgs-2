From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Tue, 05 Jul 2022 18:25:40 +0000
Message-ID: <179932.rc914082582@nixpkgs.nixlore.dev>
In-Reply-To: <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev> <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#discussion_r914082582
X-GitHub-Login: frontsideair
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

This and `doCheck` must go, other than these LGTM.
