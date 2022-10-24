From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diswall: init at 0.2.0
Date: Mon, 24 Oct 2022 17:11:43 +0000
Message-ID: <187596.rc1003560662@nixpkgs.nixlore.dev>
In-Reply-To: <187596.rc1003554386@nixpkgs.nixlore.dev>
References: <187596@nixpkgs.nixlore.dev> <187596.rc1003554386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187596#discussion_r1003560662
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/diswall/default.nix b/pkgs/applications/networking/diswall/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "diswall";
> +  version = "0.2.0";

Haven't tested yet. I haven't get there to creating a diswall service yet.
