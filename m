From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/os-specific/linux/uhk-agent/default.nix
Date: Mon, 02 Aug 2021 14:12:10 +0000
Message-ID: <132420.patch.e9e6d6452a46@nixpkgs.nixlore.dev>
In-Reply-To: <132420@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420/commits/e9e6d6452a46ad9c5d035078cf3d2941a8c7d3d4
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uhk-agent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index 6b116f769098..823ec48f8523 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -4,7 +4,7 @@ let
   version = "1.5.17";
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
-    name = "${name}.AppImage";
+    name = "${pname}-${version}.AppImage";
     sha256 = "sha256-auOoTTRmkXVDDvcmRFzQIStNlbai8bTBLb/KUjk6EAc=";
   };
 
