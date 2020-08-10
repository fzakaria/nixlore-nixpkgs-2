From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openexr: 2.4.1 -> 2.4.2
Date: Mon, 10 Aug 2020 17:53:10 +0000
Message-ID: <95102.patch.fceb87e537f0@nixpkgs.nixlore.dev>
In-Reply-To: <95102@nixpkgs.nixlore.dev>
References: <95102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95102/commits/fceb87e537f0295a635221a88a07cceeb0005f72
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
index 425afc70f37c..8601cc87d401 100644
--- a/pkgs/development/libraries/openexr/default.nix
+++ b/pkgs/development/libraries/openexr/default.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    sha256 = "020gyl8zv83ag6gbcchmqiyx9rh2jca7j8n52zx1gk4rck7kwc01";
+    sha256 = "04ga72h8fha4z31vmwyb21i7xzncn13fzr54b73rcfkb4b017s4v";
   };
 
   outputs = [ "bin" "dev" "out" "doc" ];
