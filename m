From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Sun, 28 Aug 2022 17:05:35 +0000
Message-ID: <188655.rc956756550@nixpkgs.nixlore.dev>
In-Reply-To: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev> <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#discussion_r956756550
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +let
> +  common =
> +    { buildFeatures ? [ ]
> +    }:
> +    rustPlatform.buildRustPackage rec {
> +      pname = "move";
> +      version = "f20499851934cd51f81b390954a292ca1bd419b8";

I think this should be in `unstable-YYYY-mm-dd` format - https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
