From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-magic: add alias
Date: Thu, 11 Feb 2021 15:17:26 +0000
Message-ID: <112786.patch.e85efdc00237@nixpkgs.nixlore.dev>
In-Reply-To: <112786@nixpkgs.nixlore.dev>
References: <112786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112786/commits/e85efdc00237dfe6ee1f8e5197708735f53bb98b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5129ce5c1bf9..3a0928deda8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6331,7 +6331,9 @@ in {
 
   python-lzo = callPackage ../development/python-modules/python-lzo { inherit (pkgs) lzo; };
 
-  python_magic = callPackage ../development/python-modules/python-magic { };
+  python-magic = callPackage ../development/python-modules/python-magic { };
+  python_magic = self.python-magic; # Old attr, 2021-02-10
+
 
   pythonmagick = callPackage ../development/python-modules/pythonmagick { };
 
