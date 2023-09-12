From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 12 Sep 2023 08:38:13 +0000
Message-ID: <243242.rc1322659038@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1322659038
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -192,7 +199,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0016-inherit-systemd-environment-when-calling-generators.patch
>      ./0017-core-don-t-taint-on-unmerged-usr.patch
>      ./0018-tpm2_context_init-fix-driver-name-checking.patch
> -    ./0019-bootctl-also-print-efi-files-not-owned-by-systemd-in.patch
>    ] ++ lib.optional stdenv.hostPlatform.isMusl (

[Updated musl patches are available.](https://git.openembedded.org/openembedded-core/tree/meta/recipes-core/systemd/systemd_254.bb?id=69d37620a7a0626eaee1c0b37057be2ac2687290#n35)  Up to you whether you want to include them here or leave it for somebody else to fix during staging as follow up.
