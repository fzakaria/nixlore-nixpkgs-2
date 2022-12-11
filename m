From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/lib-functions: add `versions`, `cli`
Date: Sun, 11 Dec 2022 16:12:33 +0000
Message-ID: <205643.patch.e1bb8f1e7489@nixpkgs.nixlore.dev>
In-Reply-To: <205643@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643/commits/e1bb8f1e74895b6c4365e0fb7dcded9f69d39358
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 0b188c700010..d8ac4a6787b2 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -7,12 +7,14 @@ let
     asserts = "Assert functions";
     attrsets = "Attribute-set functions";
     strings = "String manipulation functions";
+    versions = "Version string functions";
     trivial = "Miscellaneous functions";
     lists = "List manipulation functions";
     debug = "Debugging functions";
     options = "NixOS / nixpkgs option handling";
     filesystem = "Filesystem functions";
     sources = "Source filtering functions";
+    cli = "Command-line serialization functions";
   };
 
   locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
