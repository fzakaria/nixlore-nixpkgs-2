From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add zig label
Date: Mon, 14 Aug 2023 13:32:09 +0000
Message-ID: <249124.patch.5172270d9371@nixpkgs.nixlore.dev>
In-Reply-To: <249124@nixpkgs.nixlore.dev>
References: <249124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249124/commits/5172270d9371cffc6792ab81523836480cb00c4f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 941cc65e6d07..fc6202f51cf0 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -188,6 +188,10 @@
   - nixos/tests/xfce.nix
   - pkgs/desktops/xfce/**/*
 
+"6.topic: zig":
+  - pkgs/development/compilers/zig/**/*
+  - doc/hooks/zig.section.md
+
 "8.has: changelog":
   - nixos/doc/manual/release-notes/**/*
 
