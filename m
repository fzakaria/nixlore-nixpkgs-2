From: "Oliver Kopp" <kopp.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix license of JabRef
Date: Fri, 06 Jan 2023 16:45:49 +0000
Message-ID: <209336.patch.6685484be168@nixpkgs.nixlore.dev>
In-Reply-To: <209336@nixpkgs.nixlore.dev>
References: <209336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209336/commits/6685484be168aee8d97987c8993ce16b83038dc5
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jabref/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index a7b5a39d72f6..4f6ef33caec5 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
       binaryBytecode # source bundles dependencies as jars
       binaryNativeCode # source bundles dependencies as jars
     ];
-    license = licenses.gpl2;
+    license = licenses.mit;
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     maintainers = with maintainers; [ gebner linsui ];
   };
