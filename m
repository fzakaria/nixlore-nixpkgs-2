From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Mon, 12 Dec 2022 20:30:37 +0000
Message-ID: <199965.rc1046360743@nixpkgs.nixlore.dev>
In-Reply-To: <199965.rc1046180984@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev> <199965.rc1046180984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#discussion_r1046360743
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -26,6 +26,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `carnix` and `cratesIO` has been removed due to being unmaintained, use alternatives such as [naersk](https://github.com/nix-community/naersk) and [crate2nix](https://github.com/kolloch/crate2nix) instead.
>  
> +- `podman` now uses the `netavark` network stack. Users will need to run `podman system reset --force` once after upgrading their systems, this command will delete all of your containers and images.

Updated.
