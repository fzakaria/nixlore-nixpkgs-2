From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] sway: 1.6 -> 1.6.1, wlroots: 0.13.0 -> 0.14.0
Date: Thu, 08 Jul 2021 02:00:20 +0000
Message-ID: <128459.rc665816617@nixpkgs.nixlore.dev>
In-Reply-To: <128459.patch.bec2f8e4817f@nixpkgs.nixlore.dev>
References: <128459@nixpkgs.nixlore.dev> <128459.patch.bec2f8e4817f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128459#discussion_r665816617
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -31,6 +32,15 @@ stdenv.mkDerivation rec {
>      hash = "sha256-1IztedN5/I/4TDKHLJ26fSrDsvJ5QAr+cbzS2PQITDE=";
>    };
>  
> +  patches = [
> +    # To fix the build with wlroots 0.14.0:
> +    (fetchpatch {
> +      # Add fixes for wlroots 0.14.0

Redundant comment.
