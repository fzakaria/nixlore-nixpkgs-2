From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golden-cheetah-bin: mark insecure due to CVE-2023-4863
Date: Sun, 01 Oct 2023 08:09:11 +0000
Message-ID: <258357.patch.9c7795bcebd5@nixpkgs.nixlore.dev>
In-Reply-To: <258357@nixpkgs.nixlore.dev>
References: <258357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258357/commits/9c7795bcebd55999ca894d05b633a08ca2cf4f17
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0e3985db89e2a7c0ee1c61d64e7223bb0375f46)
---
 pkgs/applications/misc/golden-cheetah-bin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/golden-cheetah-bin/default.nix b/pkgs/applications/misc/golden-cheetah-bin/default.nix
index fa11f7716219..59193792d4bd 100644
--- a/pkgs/applications/misc/golden-cheetah-bin/default.nix
+++ b/pkgs/applications/misc/golden-cheetah-bin/default.nix
@@ -31,5 +31,6 @@ appimageTools.wrapType2 {
     maintainers = with maintainers; [ gador ];
     license = licenses.gpl2Plus;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    knownVulnerabilities = [ "Vendors libwebp vulnerable to CVE-2023-4863" ];
   };
 }
