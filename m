From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.jiwer: 3.0.1 -> 3.0.2
Date: Mon, 03 Jul 2023 04:50:07 +0000
Message-ID: <241212.patch.70051f807109@nixpkgs.nixlore.dev>
In-Reply-To: <241212@nixpkgs.nixlore.dev>
References: <241212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241212/commits/70051f8071090f4b3c0abeee554c7cbb5bbcbbf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jiwer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jiwer/default.nix b/pkgs/development/python-modules/jiwer/default.nix
index 94d92579d7ab..8211be5e03fd 100644
--- a/pkgs/development/python-modules/jiwer/default.nix
+++ b/pkgs/development/python-modules/jiwer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jiwer";
-  version = "3.0.1";
+  version = "3.0.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-bH5TE6mcSG+WqvjW8Sd/o5bCBJmv9zurFEG2cVY/vYQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-z+M0/mftitLV2OaaQvTdRehtt16FFeBjqR//S5ad1XE=";
   };
 
   nativeBuildInputs = [
