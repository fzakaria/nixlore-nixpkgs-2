From: "justinlime" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Reorder
Date: Mon, 26 Jun 2023 20:00:14 +0000
Message-ID: <239992.patch.c3ca54d86696@nixpkgs.nixlore.dev>
In-Reply-To: <239992@nixpkgs.nixlore.dev>
References: <239992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239992/commits/c3ca54d86696ce08d1f541ebc8d7e2854f088b6f
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b350f8a270d..33c390b47149 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5561,10 +5561,10 @@ with pkgs;
 
   mat2 = with python3.pkgs; toPythonApplication mat2;
 
-  maxfetch = callPackage ../misc/maxfetch { };
-
   maxcso = callPackage ../tools/archivers/maxcso { };
 
+  maxfetch = callPackage ../misc/maxfetch { };
+
   medusa = callPackage ../tools/security/medusa { };
 
   megasync = libsForQt5.callPackage ../applications/misc/megasync {
