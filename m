From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: unstable-2021-04-22 -> unstable-2021-06-01
Date: Thu, 03 Jun 2021 19:39:20 +0000
Message-ID: <125196.rc645076476@nixpkgs.nixlore.dev>
In-Reply-To: <125196.rc644916125@nixpkgs.nixlore.dev>
References: <125196@nixpkgs.nixlore.dev> <125196.rc644916125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125196#discussion_r645076476
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -1,20 +1,27 @@
> -{ lib, fetchFromGitLab, rustPlatform }:
> +{ lib, fetchFromGitLab, rustPlatform, scdoc }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "kile-wl";
> -  version = "unstable-2021-04-22";
> +  version = "unstable-2021-06-01";

Added in b75441c.
