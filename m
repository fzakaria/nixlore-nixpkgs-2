From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendme: 0.37.2 -> 0.37.3
Date: Mon, 14 Dec 2026 02:52:08 +0000
Message-ID: <602162.patch.493e26a8ca16@nixpkgs.nixlore.dev>
In-Reply-To: <602162@nixpkgs.nixlore.dev>
References: <602162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602162/commits/493e26a8ca1676bea69e46ae3bda0e62dfd9640a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sendme/package.nix b/pkgs/by-name/se/sendme/package.nix
index 21d71864ef83..4862d78279d4 100644
--- a/pkgs/by-name/se/sendme/package.nix
+++ b/pkgs/by-name/se/sendme/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sendme";
-  version = "0.37.2";
+  version = "0.37.3";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = "sendme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SFZzEFBaVOpeS5s9Tx431zuUaXusTiYMsUWRjykaxzM=";
+    hash = "sha256-zY4kDPconK8/+RNVRegHTp0zkXnipCjShTNdMEil/3U=";
   };
 
-  cargoHash = "sha256-BLAZSDlhcANeadN3HakC7BhUSO8f4TLN8cnZJ5NPu3A=";
+  cargoHash = "sha256-P5CI1/KUAAcxIU8nbzr03+oM7VfSqfkdnEJsDMnzz3c=";
 
   # The tests require contacting external servers.
   doCheck = false;
