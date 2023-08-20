From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: init at 0.1.158
Date: Sun, 20 Aug 2023 14:56:04 +0000
Message-ID: <249843.rc1299391130@nixpkgs.nixlore.dev>
In-Reply-To: <249843.patch.8dd75828e405@nixpkgs.nixlore.dev>
References: <249843@nixpkgs.nixlore.dev> <249843.patch.8dd75828e405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249843#discussion_r1299391130
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/update.sh b/pkgs/applications/audio/openutau/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash curl nix jq common-updater-scripts
> +
> +set -euo pipefail
> +
> +nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"

this only checks if we are in a git repo not if we are in nixpkgs right?
