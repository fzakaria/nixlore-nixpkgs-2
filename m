From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb: default to foundationdb71
Date: Wed, 24 May 2023 22:12:54 +0000
Message-ID: <233883.patch.67e395350502@nixpkgs.nixlore.dev>
In-Reply-To: <233883@nixpkgs.nixlore.dev>
References: <233883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233883/commits/67e395350502bbf96bae8981bdf3be9850054a0a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 +-
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d99f4c6ce114..33c3e14bb6a3 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -2,7 +2,7 @@
 
 ## Highlights {#sec-release-23.11-highlights}
 
-- Create the first release note entry in this section!
+- FoundationDB now defaults to major version 7.
 
 ## New Services {#sec-release-23.11-new-services}
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12d50486e9f6..8250db081cad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7766,7 +7766,7 @@ with pkgs;
     foundationdb71
   ;
 
-  foundationdb = foundationdb61;
+  foundationdb = foundationdb71;
 
   fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
 
