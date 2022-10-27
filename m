From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: 1.5.17 -> 2.0.2
Date: Thu, 27 Oct 2022 07:30:08 +0000
Message-ID: <198022.patch.1af10e8351b2@nixpkgs.nixlore.dev>
In-Reply-To: <198022@nixpkgs.nixlore.dev>
References: <198022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198022/commits/1af10e8351b2c8de4e7f3f45aa6b3d9940460252
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uhk-agent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index 688a743fa9c1..6c4a16169ac8 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -1,11 +1,11 @@
 { appimageTools, lib, fetchurl, polkit, udev }:
 let
   pname = "uhk-agent";
-  version = "1.5.17";
+  version = "2.0.2";
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-auOoTTRmkXVDDvcmRFzQIStNlbai8bTBLb/KUjk6EAc=";
+    sha256 = "sha256-MlxC7sAP1ehFKHFCRg7vhjMY0VODkEqKyJxrDtTZCHQ=";
   };
 
   appimageContents = appimageTools.extract {
