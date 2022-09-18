From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostwriter: 2.1.5 -> 2.1.6
Date: Sun, 18 Sep 2022 03:24:00 +0000
Message-ID: <191732.patch.14510d1c850c@nixpkgs.nixlore.dev>
In-Reply-To: <191732@nixpkgs.nixlore.dev>
References: <191732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191732/commits/14510d1c850c7f1135bdb0fa756c62c57973a9f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ghostwriter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/ghostwriter/default.nix b/pkgs/applications/editors/ghostwriter/default.nix
index f4d24c018786..ce8b101e4e77 100644
--- a/pkgs/applications/editors/ghostwriter/default.nix
+++ b/pkgs/applications/editors/ghostwriter/default.nix
@@ -14,13 +14,13 @@
 
 mkDerivation rec {
   pname = "ghostwriter";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "wereturtle";
     repo = pname;
     rev = version;
-    hash = "sha256-YmZrT/KZUa34A0mMDM423GL99BDLrqrio7gNEW833SI=";
+    hash = "sha256-Yiy3hOr8aFNJGNSFsb7gHJ+K/OTO9jH8HgUZofYJkpU=";
   };
 
   nativeBuildInputs = [ qmake pkg-config qttools ];
