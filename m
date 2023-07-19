From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 19 Jul 2023 15:47:35 +0000
Message-ID: <243242.rc1268275720@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1268275720
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -189,14 +191,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0016-inherit-systemd-environment-when-calling-generators.patch
>      ./0017-core-don-t-taint-on-unmerged-usr.patch
>      ./0018-tpm2_context_init-fix-driver-name-checking.patch
> -    ./0019-bootctl-also-print-efi-files-not-owned-by-systemd-in.patch

You need to remove the patch from the tree too
