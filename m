From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Mon, 25 Apr 2022 06:19:17 +0000
Message-ID: <147786.rc857288709@nixpkgs.nixlore.dev>
In-Reply-To: <147786.rc857237044@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.rc857237044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r857288709
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/supergfxctl/default.nix b/pkgs/tools/misc/supergfxctl/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, rustPlatform, fetchFromGitLab, pkg-config, udev, kmod }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "supergfxctl";
> +  version = "2.0.5";

I'd rather get this merged first before I keep updating this PR over and over again to be perfectly honest
