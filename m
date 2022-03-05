From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] fix(cozy-drive): Fix unwanted deletion on clipcat rl
Date: Sat, 05 Mar 2022 10:19:23 +0000
Message-ID: <162870.patch.83980cf6b6ed@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/83980cf6b6ed51f0d1b6a907b44274e5eff264b1
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2111.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 19e27ddb9ea7..1354d0e1f637 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -27,6 +27,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 - [btrbk](https://digint.ch/btrbk/index.html), a backup tool for btrfs subvolumes, taking advantage of btrfs specific capabilities to create atomic snapshots and transfer them incrementally to your backup locations. Available as [services.btrbk](options.html#opt-services.brtbk.instances).
 
 - [clipcat](https://github.com/xrelkd/clipcat/), an X11 clipboard manager written in Rust. Available at [services.clipcat](options.html#o
+pt-services.clipcat.enable).
 
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
