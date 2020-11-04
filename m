From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qtcurve: fix build for qt 5.15
Date: Wed, 04 Nov 2020 07:44:30 +0000
Message-ID: <102727.patch.a6f3694c430a@nixpkgs.nixlore.dev>
In-Reply-To: <102727@nixpkgs.nixlore.dev>
References: <102727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102727/commits/a6f3694c430a0a02168052e9d7c0b858665fcdea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qtcurve/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index 719b1ce1a487..7391bd54780a 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -23,6 +23,10 @@ in mkDerivation {
       url = "https://github.com/KDE/qtcurve/commit/ee2228ea2f18ac5da9b434ee6089381df815aa94.patch";
       sha256 = "1vz5frsrsps93awn84gk8d7injrqfcyhc1rji6s0gsgsp5z9sl34";
     })
+    (fetchpatch {
+      url = "https://github.com/KDE/qtcurve/commit/44e2a35ebb164dcab0bad1a9158b1219a3ff6504.patch";
+      sha256 = "0xc78lxsclxzvj8v8b8mkylamz4qdlx9ng297ckhs0qy3dfkcjk3";
+    })
   ];
 
   enableParallelBuilding = true;
