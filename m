From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] qt6.qtModule: make patches optional TODO fixup ea39f7a
Date: Sat, 16 Oct 2021 14:45:26 +0000
Message-ID: <141883.patch.4f18b51b9322@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4f18b51b93229194f467fb42abfba2a7abbf9548
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index b67965098351..6fb64a2abe6c 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,6 +1,6 @@
 { lib, mkDerivation, perl, cmake }:
 
-{ self, srcs, patches }:
+{ self, srcs, patches ? [] }:
 
 args:
 
