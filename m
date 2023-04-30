From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.npeg: 1.0.1 -> 1.2.1
Date: Sun, 30 Apr 2023 09:53:59 +0000
Message-ID: <229093.patch.879dce99e75b@nixpkgs.nixlore.dev>
In-Reply-To: <229093@nixpkgs.nixlore.dev>
References: <229093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229093/commits/879dce99e75b337b13319b4c8838f5a304b513c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/npeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/npeg/default.nix b/pkgs/development/nim-packages/npeg/default.nix
index 552449b7102a..51c7383bff3e 100644
--- a/pkgs/development/nim-packages/npeg/default.nix
+++ b/pkgs/development/nim-packages/npeg/default.nix
@@ -2,12 +2,12 @@
 
 buildNimPackage rec {
   pname = "npeg";
-  version = "1.0.1";
+  version = "1.2.1";
   src = fetchFromGitHub {
     owner = "zevv";
     repo = pname;
     rev = version;
-    hash = "sha256-EN3wTSa+WveO7V29A2lJgWLwIlHzQE8t7T2m4u7niMc=";
+    hash = "sha256-kN91cp50ZL4INeRWqwrRK6CAkVXUq4rN4YlcN6WL/3Y=";
   };
   doCheck = true;
   meta = src.meta // {
