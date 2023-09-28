From: "Ezyrath" <9325242+Ezyrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 2.0.3.17006 -> 2.0.4.17212
Date: Thu, 28 Sep 2023 18:29:29 +0000
Message-ID: <257877.patch.dc0174776fc3@nixpkgs.nixlore.dev>
In-Reply-To: <257877@nixpkgs.nixlore.dev>
References: <257877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257877/commits/dc0174776fc340249cf8b580c93125e73b92dbe8
X-GitHub-Login: Ezyrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jetbrains-toolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
index e82c0f591262..1a2304d34044 100644
--- a/pkgs/applications/misc/jetbrains-toolbox/default.nix
+++ b/pkgs/applications/misc/jetbrains-toolbox/default.nix
@@ -10,11 +10,11 @@
 }:
 let
   pname = "jetbrains-toolbox";
-  version = "2.0.3.17006";
+  version = "2.0.4.17212";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    sha256 = "sha256-jZzGoeYv9HxuJmHrQKm5kgReARaoMr2kPe+SWkWOBAw=";
+    sha256 = "sha256-lnTYLZJBiM8nnUvMqtcp/i/VNek/9zlxYyZFa+hew5g=";
     stripRoot = false;
   };
 
