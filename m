From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] kweather: Fix build for 21.08
Date: Wed, 14 Jul 2021 05:29:02 +0000
Message-ID: <130151.patch.b9ecb689753d@nixpkgs.nixlore.dev>
In-Reply-To: <130151@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151/commits/b9ecb689753d392d49237823083aec626c73ea58
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/plasma-mobile/kweather.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/plasma-mobile/kweather.nix b/pkgs/applications/plasma-mobile/kweather.nix
index 8d12c76646b5..497061624b92 100644
--- a/pkgs/applications/plasma-mobile/kweather.nix
+++ b/pkgs/applications/plasma-mobile/kweather.nix
@@ -11,6 +11,7 @@
 , kquickcharts
 , kweathercore
 , plasma-framework
+, qtcharts
 , qtquickcontrols2
 }:
 
@@ -30,6 +31,7 @@ mkDerivation rec {
     kquickcharts
     kweathercore
     plasma-framework
+    qtcharts
     qtquickcontrols2
   ];
 
