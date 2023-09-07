From: "Ezyrath" <9325242+Ezyrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains-toolbox: 2.0.2.16660 -> 2.0.3.17006
Date: Thu, 07 Sep 2023 10:55:34 +0000
Message-ID: <253835.patch.af801525d1c6@nixpkgs.nixlore.dev>
In-Reply-To: <253835@nixpkgs.nixlore.dev>
References: <253835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253835/commits/af801525d1c6779750154f62f3af5ab87eab6621
X-GitHub-Login: Ezyrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jetbrains-toolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
index 205ef838203e..e82c0f591262 100644
--- a/pkgs/applications/misc/jetbrains-toolbox/default.nix
+++ b/pkgs/applications/misc/jetbrains-toolbox/default.nix
@@ -10,11 +10,11 @@
 }:
 let
   pname = "jetbrains-toolbox";
-  version = "2.0.2.16660";
+  version = "2.0.3.17006";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    sha256 = "sha256-iz9bUkeQZs0k3whRZuIl/KtSn7KlTq1urQ2I+D292MM=";
+    sha256 = "sha256-jZzGoeYv9HxuJmHrQKm5kgReARaoMr2kPe+SWkWOBAw=";
     stripRoot = false;
   };
 
