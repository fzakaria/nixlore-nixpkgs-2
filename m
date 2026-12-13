From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchline-extended: 1.4.0 -> 1.4.1
Date: Sun, 13 Dec 2026 19:10:25 +0000
Message-ID: <601974.patch.08787f5432bd@nixpkgs.nixlore.dev>
In-Reply-To: <601974@nixpkgs.nixlore.dev>
References: <601974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601974/commits/08787f5432bdd778d9f2e0242871428394dcedaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytouchline-extended/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index a2bb4b8d1cbb..f7a602c773b6 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytouchline-extended";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = finalAttrs.version;
-    hash = "sha256-SV2g2ZK7HBrnKu4yYHnRIV8dCksMLHwiKweNLvMj7LE=";
+    hash = "sha256-lRvP5BmpjWKOnWfnJGaZem7tkVoZWn/LU8Neu6bmykM=";
   };
 
   postPatch = ''
