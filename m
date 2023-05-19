From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Fri, 19 May 2023 16:31:01 +0000
Message-ID: <232651.rc1199156406@nixpkgs.nixlore.dev>
In-Reply-To: <232651.rc1198556530@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev> <232651.rc1198556530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#discussion_r1199156406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-plymouth/default.nix b/pkgs/data/themes/catppuccin-plymouth/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, variant ? "macchiato" }:
> +
> +assert lib.assertMsg

I am not familiar with this, but the example seems to assume this kind of use case.
https://github.com/NixOS/nixpkgs/blob/628d4bb6e9f4f0c30cfd9b23d3c1cdcec9d3cb5c/lib/trivial.nix#L395-L405
