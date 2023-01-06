From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dokuwiki: Add e1mo as maintainer
Date: Fri, 06 Jan 2023 22:47:37 +0000
Message-ID: <209389.patch.8d4251f4916c@nixpkgs.nixlore.dev>
In-Reply-To: <209389@nixpkgs.nixlore.dev>
References: <209389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209389/commits/8d4251f4916c0f87cf00096372b51d46d00d647b
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 1 +
 nixos/tests/dokuwiki.nix                     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index d90dd8ace412..36871178d85e 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -601,5 +601,6 @@ in
     _1000101
     onny
     dandellion
+    e1mo
   ];
 }
diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index 034d6f94af29..0b6e29348b7a 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -89,6 +89,7 @@ in {
     maintainers = with maintainers; [
       _1000101
       onny
+      e1mo
     ];
   };
 
