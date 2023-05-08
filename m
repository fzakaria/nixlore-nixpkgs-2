From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: fix typo
Date: Mon, 08 May 2023 17:18:15 +0000
Message-ID: <230735.patch.cb3cb2eb334f@nixpkgs.nixlore.dev>
In-Reply-To: <230735@nixpkgs.nixlore.dev>
References: <230735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230735/commits/cb3cb2eb334f70f3e7d377a63f54c752b055a283
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"utilties" -> "utilities"
---
 pkgs/tools/networking/mu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
index 7326242371a3..774e5c62b779 100644
--- a/pkgs/tools/networking/mu/default.nix
+++ b/pkgs/tools/networking/mu/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = with lib; {
-    description = "A collection of utilties for indexing and searching Maildirs";
+    description = "A collection of utilities for indexing and searching Maildirs";
     license = licenses.gpl3Plus;
     homepage = "https://www.djcbsoftware.nl/code/mu/";
     changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
