From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .pad folder when making torrents in qbittorrent-4.3.3 (unstable)
Date: Sun, 21 Mar 2021 17:13:57 +0000
Message-ID: <117130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117130
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
A .pad folder is created when making torrents using qbittorrent

**To Reproduce**
Steps to reproduce the behavior:
1. Switch to the unstable branch
2. Install qbittorrent (It should be 4.3.3)
3. Go to Tools -> Torrent Creator
4. Create a torrent

**Expected behavior**
A .pad folder should NOT be created

**Screenshots**
![](https://ptpimg.me/sh82u5.png)

**Additional context**
This really creates problems when creating torrents for private trackers as they render such torrents invalid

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
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117130
