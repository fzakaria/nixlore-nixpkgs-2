From: "Jasper Woudenberg" <mail@jasperwoudenberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resilio: Add jwoudenberg as extra maintainer
Date: Sat, 05 Jun 2021 14:46:46 +0000
Message-ID: <125803.patch.d461c6704389@nixpkgs.nixlore.dev>
In-Reply-To: <125803@nixpkgs.nixlore.dev>
References: <125803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125803/commits/d461c67043899dc22c375a7799b5f13b833318d6
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/resilio.nix         | 2 ++
 pkgs/applications/networking/resilio-sync/default.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/resilio.nix b/nixos/modules/services/networking/resilio.nix
index 5a861dd874cb..cc9495bf2383 100644
--- a/nixos/modules/services/networking/resilio.nix
+++ b/nixos/modules/services/networking/resilio.nix
@@ -285,4 +285,6 @@ in
       };
     };
   };
+
+  meta.maintainers = with maintainers; [ jwoudenberg ];
 }
diff --git a/pkgs/applications/networking/resilio-sync/default.nix b/pkgs/applications/networking/resilio-sync/default.nix
index 3d12b11b5141..c52e96066f8c 100644
--- a/pkgs/applications/networking/resilio-sync/default.nix
+++ b/pkgs/applications/networking/resilio-sync/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license     = licenses.unfreeRedistributable;
     platforms   = platforms.linux;
-    maintainers = with maintainers; [ domenkozar thoughtpolice cwoac ];
+    maintainers = with maintainers; [ domenkozar thoughtpolice cwoac jwoudenberg ];
   };
 }
