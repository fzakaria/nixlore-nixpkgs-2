From: "Greg Warner" <gdwarner@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/logseq/default.nix
Date: Tue, 13 Sep 2022 17:02:56 +0000
Message-ID: <191091.patch.a10281bf401e@nixpkgs.nixlore.dev>
In-Reply-To: <191091@nixpkgs.nixlore.dev>
References: <191091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191091/commits/a10281bf401ea3b67cfe596903f81bde91ea5832
X-GitHub-Login: gdw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <github@humanleg.org.uk>
---
 pkgs/applications/misc/logseq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 7f9afcb2a4e5..04bfa9e21a49 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -15,6 +15,7 @@ let
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ weihua ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 
   src =
