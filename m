From: =?utf-8?q?Jonas_Sch=C3=BCrmann?= <me@jonas-schuermann.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.mps: fix license
Date: Wed, 03 Feb 2021 11:29:20 +0000
Message-ID: <111737.patch.8982abf3d5b3@nixpkgs.nixlore.dev>
In-Reply-To: <111737@nixpkgs.nixlore.dev>
References: <111737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111737/commits/8982abf3d5b38ea68748e1bbf855042d5a64c332
X-GitHub-Login: MazeChaZer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetbrains MPS is licensed under the Apache 2.0 license and all third-party
libraries use proper open source licenses as well, so I see no reason why MPS
would be marked as unfree.
---
 pkgs/applications/editors/jetbrains/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index c2415cf4f21b..6934b0611e80 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -336,7 +336,7 @@ in
     name = "mps-${version}";
     version = "2020.3"; /* updated by script */
     description = "Create your own domain-specific language";
-    license = lib.licenses.unfree;
+    license = lib.licenses.asl20;
     src = fetchurl {
       url = "https://download.jetbrains.com/mps/2020.3/MPS-${version}.tar.gz";
       sha256 = "0dr1z2sxarz1xif4swxx28hpzsyjd86m0c3xdaw5lmpqwqlzvc5h"; /* updated by script */
