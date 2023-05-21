From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] A
Date: Sun, 21 May 2023 12:58:20 +0000
Message-ID: <233229.patch.cc431ab1a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <233229@nixpkgs.nixlore.dev>
References: <233229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233229/commits/cc431ab1a0b4e2989bd023da5ef9bf4f1f881fad
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d5802d56fe4..737aca5945bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17235,6 +17235,7 @@ with pkgs;
   tcl = tcl-8_6;
   tcl-8_5 = callPackage ../development/interpreters/tcl/8.5.nix { };
   tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
+  tcl-8_7 = callPackage ../development/interpreters/tcl/8.7.nix { };
 
   tclreadline = callPackage ../development/interpreters/tclreadline { };
 
