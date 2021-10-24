From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of `rustup` fails in tests: Text file busy
Date: Sun, 24 Oct 2021 10:21:06 +0000
Message-ID: <142629.c950298052@nixpkgs.nixlore.dev>
In-Reply-To: <142629@nixpkgs.nixlore.dev>
References: <142629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142629#issuecomment-950298052
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me (at da675ab0ef8ac399a2c022bbfaf7931b18b86831) on btrfs but non-hardened kernel:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.74, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3892.70904d4a992, nixos-unstable-21.11pre323790.5f0194220f2"`
 - channels(symphorien): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
