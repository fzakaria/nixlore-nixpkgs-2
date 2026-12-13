From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] planify: 4.21.2 -> 4.21.3
Date: Sun, 13 Dec 2026 15:36:41 +0000
Message-ID: <601898.patch.bc8010fbbe41@nixpkgs.nixlore.dev>
In-Reply-To: <601898@nixpkgs.nixlore.dev>
References: <601898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601898/commits/bc8010fbbe415c4f78352e577b8a5997a9d2aed1
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index b1d3e1d6b662..b5ac7385426d 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planify";
-  version = "4.21.2";
+  version = "4.21.3";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2YNTodQHgSBbvrETESPBkWb7zoinHowz27eE8HjCkQE=";
+    hash = "sha256-iKbwMcsYWrTWLN8ykdG2Urbuj8VS4ON2QjiwQAwI2Y8=";
     fetchSubmodules = true;
   };
 
