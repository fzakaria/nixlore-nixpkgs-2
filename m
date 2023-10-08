From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glow: 1.5.0 -> 1.5.1
Date: Sun, 08 Oct 2023 04:29:45 +0000
Message-ID: <257931.rc1349620744@nixpkgs.nixlore.dev>
In-Reply-To: <257931.rc1349426880@nixpkgs.nixlore.dev>
References: <257931@nixpkgs.nixlore.dev> <257931.rc1349426880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257931#discussion_r1349620744
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -3,19 +3,27 @@
> [...]
> +  vendorHash = "sha256-VLuhkpibcm7t0lDMR+tZyV+tMZeIqe58UuRiU0Drjgw=";
> +
> +  # Remove whenever https://github.com/charmbracelet/glow/pull/496 is merged and a release with it is available
> +  patches = [(fetchpatch {
> +    url = "https://github.com/charmbracelet/glow/pull/496.patch";
> +    name = "go-1-17-patch";
> +    hash = "sha256-J6zjOdWz2P7/AGbV5cAQiC6n4ndWWAeilcBuDJoTZcQ=";
> +  })];

fixed in https://github.com/NixOS/nixpkgs/pull/257931/commits/abbdc72d08ff5773aa2791bfb22ebdd1b88cff6f
