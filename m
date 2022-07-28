From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deploy-rs: init 2022-05-26
Date: Thu, 28 Jul 2022 08:32:46 +0000
Message-ID: <182950.rc931934729@nixpkgs.nixlore.dev>
In-Reply-To: <182950.rc931307491@nixpkgs.nixlore.dev>
References: <182950@nixpkgs.nixlore.dev> <182950.rc931307491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182950#discussion_r931934729
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, CoreServices, SystemConfiguration }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "deploy-rs-unstable";
> +  version = "2022-05-26";

Thanks, I'll make sure to fix this upon the next version bump
