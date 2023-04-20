From: "Stef Dunlap" <stef@kindrobot.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: add kindrowboat (myself) as maintainer
Date: Thu, 20 Apr 2023 16:37:00 +0000
Message-ID: <227299.patch.ef3aae1a63fe@nixpkgs.nixlore.dev>
In-Reply-To: <227299@nixpkgs.nixlore.dev>
References: <227299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227299/commits/ef3aae1a63fe8905f18a5360cdee3e1da3a0fa95
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/opera/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index 99ec447b6db7..be8a180b326f 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -137,5 +137,6 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ kindrowboat ];
   };
 }
