From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcard: Document the program name
Date: Thu, 17 Aug 2023 21:53:02 +0000
Message-ID: <249825.patch.9fa72b8aee35@nixpkgs.nixlore.dev>
In-Reply-To: <249825@nixpkgs.nixlore.dev>
References: <249825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249825/commits/9fa72b8aee353dc94d97d502bc4ebac15056aaaa
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides the hint for `command-not-found vcard`.
---
 pkgs/development/python-modules/vcard/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 20cb8da0d413..5e83f498722b 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
       This program can be used for strict validation and parsing of vCards. It currently supports vCard 3.0 (RFC 2426).
     '';
     license = lib.licenses.agpl3Plus;
+    mainProgram = "vcard";
     maintainers = [ lib.maintainers.l0b0 ];
   };
 }
