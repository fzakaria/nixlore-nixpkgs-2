From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:10:12 +0000
Message-ID: <120015.rc694666644@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694666644
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/find-libs.nix b/nixos/modules/system/boot/find-libs.nix
> @@ -0,0 +1,46 @@
> +{ writeShellScriptBin, patchelf }:

can we split out the refactoring of moving these two scripts into different files? I'd love to pick them into master already (as long as they are a no-op). This reduces the amount of changes this PR introduces and we can rule out some issues during the transition.
