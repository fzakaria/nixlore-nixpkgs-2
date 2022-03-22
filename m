From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-systemmonitor: add required dependencies
Date: Tue, 22 Mar 2022 23:20:22 +0000
Message-ID: <165340.patch.fa80524e17a7@nixpkgs.nixlore.dev>
In-Reply-To: <165340@nixpkgs.nixlore.dev>
References: <165340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165340/commits/fa80524e17a7b2cd83e4011a801fd7b2f72c2c7c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44d602cc8f13849187d5bdca9f0b1cb270ef97e4)
---
 pkgs/desktops/plasma-5/plasma-systemmonitor.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-systemmonitor.nix b/pkgs/desktops/plasma-5/plasma-systemmonitor.nix
index f69808bf4528..70002151d159 100644
--- a/pkgs/desktops/plasma-5/plasma-systemmonitor.nix
+++ b/pkgs/desktops/plasma-5/plasma-systemmonitor.nix
@@ -11,6 +11,9 @@
 , kitemviews
 , knewstuff
 , libksysguard
+, kquickcharts
+, ksystemstats
+, qqc2-desktop-style
 , qtbase
 }:
 
@@ -27,5 +30,8 @@ mkDerivation {
     knewstuff
     kiconthemes
     libksysguard
+    kquickcharts
+    ksystemstats
+    qqc2-desktop-style
   ];
 }
