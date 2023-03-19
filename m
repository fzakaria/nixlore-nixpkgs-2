From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Sun, 19 Mar 2023 20:35:16 +0000
Message-ID: <221733.rc1141464742@nixpkgs.nixlore.dev>
In-Reply-To: <221733.patch.9f5fbf001faa@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev> <221733.patch.9f5fbf001faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#discussion_r1141464742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/angelfish.nix b/pkgs/applications/kde/angelfish.nix
> @@ -15,13 +14,14 @@
> [...]
>  , rustPlatform
>  , srcs
>  
>  # These must be updated in tandem with package updates.
> -, cargoShaForVersion ? "23.01.0"
> -, cargoSha256 ? "sha256-dIXA875HsG56baHrTWw9L560n4s0wRv6Ag/2oj1x0gk="
> +, cargoShaForVersion ? "23.03.80"
> +, cargoSha256 ? "sha256-nXWQNXVlPWRQdDPXR5NsHJR6kaLxV7UxPC0OIubH/4c="

Can we inline them. with finalAttrs such hacks should no longer be necessary
