From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird-lg: add e1mo as maintainer
Date: Mon, 19 Jun 2023 23:00:57 +0000
Message-ID: <238656.patch.a6fe2bd4bcf1@nixpkgs.nixlore.dev>
In-Reply-To: <238656@nixpkgs.nixlore.dev>
References: <238656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238656/commits/a6fe2bd4bcf19d60f960267d90d7eed4a42ea1fc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16f96cf4eef17925b326454589790beaf4cecc8a)
---
 pkgs/servers/bird-lg/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/bird-lg/default.nix b/pkgs/servers/bird-lg/default.nix
index 5b572b1aeb08..3be96f80cd8f 100644
--- a/pkgs/servers/bird-lg/default.nix
+++ b/pkgs/servers/bird-lg/default.nix
@@ -26,7 +26,10 @@ let
         homepage = "https://github.com/xddxdd/bird-lg-go";
         changelog = "https://github.com/xddxdd/bird-lg-go/releases/tag/v${version}";
         license = licenses.gpl3Plus;
-        maintainers = with maintainers; [ tchekda ];
+        maintainers = with maintainers; [
+          tchekda
+          e1mo
+        ];
       };
     };
 
