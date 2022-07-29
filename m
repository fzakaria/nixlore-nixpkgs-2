From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.plantuml-markdown: remove whitespace
Date: Fri, 29 Jul 2022 11:14:25 +0000
Message-ID: <183637.patch.a6f9b166fd8a@nixpkgs.nixlore.dev>
In-Reply-To: <183637@nixpkgs.nixlore.dev>
References: <183637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183637/commits/a6f9b166fd8a229036c373cfa752bd64bdf4f8b4
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3218e9d6b40..902d3b9be6fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6775,7 +6775,7 @@ in {
 
   plantuml = callPackage ../development/python-modules/plantuml { };
 
-  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown { 
+  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown {
     inherit (pkgs) plantuml;
   };
 
