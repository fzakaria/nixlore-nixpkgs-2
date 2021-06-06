From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carp: 0.5.0 -> 0.5.1_macOS
Date: Sun, 06 Jun 2021 23:58:18 +0000
Message-ID: <126025.patch.3fd9d3f7ea5f@nixpkgs.nixlore.dev>
In-Reply-To: <126025@nixpkgs.nixlore.dev>
References: <126025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126025/commits/3fd9d3f7ea5fb0bc4cbc7e3ae7d069a1f5b49c9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/carp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
index d83e70a703aa..480f007de644 100644
--- a/pkgs/development/compilers/carp/default.nix
+++ b/pkgs/development/compilers/carp/default.nix
@@ -3,13 +3,13 @@
 haskellPackages.mkDerivation rec {
 
   pname = "carp";
-  version = "0.5.0";
+  version = "0.5.1_macOS";
 
   src = fetchFromGitHub {
     owner = "carp-lang";
     repo = "Carp";
     rev = "v${version}";
-    sha256 = "sha256-nTSMY8bq0b/JvE/XQGDC4St2sqdni12E5WQU5FXnuCg=";
+    sha256 = "sha256-idxjzrvutDygRRnlpMUISWl/z9W59cuvo61Jh8UrkKs=";
   };
 
   buildTools = [ makeWrapper ];
