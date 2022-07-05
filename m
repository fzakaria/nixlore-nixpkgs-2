From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/qt5: add maintainer
Date: Tue, 05 Jul 2022 13:41:08 +0000
Message-ID: <180240.patch.47ba8cdcc709@nixpkgs.nixlore.dev>
In-Reply-To: <180240@nixpkgs.nixlore.dev>
References: <180240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180240/commits/47ba8cdcc7096242bd98f9d9631fa9dd4974cf53
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
index f0ea6825db10..542a96ba6b06 100644
--- a/nixos/modules/config/qt5.nix
+++ b/nixos/modules/config/qt5.nix
@@ -18,6 +18,7 @@ let
 in
 
 {
+  meta.maintainers = [ maintainers.romildo ];
 
   options = {
     qt5 = {
