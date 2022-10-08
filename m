From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sat, 08 Oct 2022 19:58:43 +0000
Message-ID: <193600.rc990689400@nixpkgs.nixlore.dev>
In-Reply-To: <193600.rc990688311@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev> <193600.rc990688311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#discussion_r990689400
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -83,45 +83,55 @@ in rec {
> [...]
> +        "nixos.tests.boot.biosCdrom"
> +        "nixos.tests.installer.lvm"
> +        "nixos.tests.installer.separateBoot"
> +        "nixos.tests.installer.simple"
> +      ])
> +      (map onSupported [
> +        "nixos.dummy"
> +        "nixos.iso_minimal"

Sounds good to me.
