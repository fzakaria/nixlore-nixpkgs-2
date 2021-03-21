From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't add custom themes/override themes in qbittorrent (unstable)
Date: Sun, 21 Mar 2021 17:36:50 +0000
Message-ID: <117131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117131
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The theme doesn't change after adding a .qbtheme or by using libsForQt514.qtstyleplugins to override it with gtk2

**To Reproduce**
Steps to reproduce the behavior:
1. Switch to unstable branch
2. Install qbittorrent
3. Go to Edit -> Personal Preferences -> Behaviour -> Interface -> Check 'Custom UI Theme' and select a .qbtheme file

**Expected behavior**
The theme should be applied on a restart.

**Additional context**
I would much rather use qtstyleplugins but it is broken too so I went for this but this isn't working either

**Notify maintainers**
@Anton-Latukha 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.106, NixOS, 21.05pre276515.1f77a4c8c74 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre276515.1f77a4c8c74, nixpkgs-21.05pre276933.fcab19deb78"`
 - channels(otaku619): `"nixos-21.05pre277486.f5e8bdd07d1, nixos-old-20.03.3325.462c6fe4b11, nixos-stable-20.09.3545.66f4dc4fd1b, nixpkgs-21.05pre277683.4e0d3868c67"`
 - nixpkgs: `/home/otaku619/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117131
