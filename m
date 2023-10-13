From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.qqc2-suru-style: Add meta.changelog
Date: Fri, 13 Oct 2023 13:37:14 +0000
Message-ID: <260892.patch.75597507ddbd@nixpkgs.nixlore.dev>
In-Reply-To: <260892@nixpkgs.nixlore.dev>
References: <260892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260892/commits/75597507ddbd686837fe5e5b5bfeb15beb970bbf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
index d9367cfdd2b3..5717ae35f113 100644
--- a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
+++ b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Suru Style for QtQuick Controls 2";
     homepage = "https://gitlab.com/ubports/development/core/qqc2-suru-style";
+    changelog = "https://gitlab.com/ubports/development/core/qqc2-suru-style/-/blob/${finalAttrs.version}/ChangeLog";
     license = with licenses; [ gpl2Plus lgpl3Only cc-by-sa-30 ];
     maintainers = teams.lomiri.members;
     platforms = platforms.unix;
