From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tmux.fish: init at e2f67a396c501972a56504fde4065a8c28feba50
Date: Mon, 03 Apr 2023 08:29:23 +0000
Message-ID: <214975.rc1155642940@nixpkgs.nixlore.dev>
In-Reply-To: <214975.r1368527374@nixpkgs.nixlore.dev>
References: <214975@nixpkgs.nixlore.dev> <214975.r1368527374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214975#discussion_r1155642940
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/tmux.nix b/pkgs/shells/fish/plugins/tmux.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, buildFishPlugin, fetchFromGitHub, tmux }:
> +
> +buildFishPlugin rec {
> +  pname = "tmux.fish";
> +  version = "e2f67a396c501972a56504fde4065a8c28feba50";

The version must be "unstable-YYYY-MM-DD".
See, https://nixos.org/manual/nixpkgs/stable/#sec-package-naming.
