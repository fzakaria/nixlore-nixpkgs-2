From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] psutils: set platforms
Date: Thu, 06 Jul 2023 09:18:52 +0000
Message-ID: <241869.patch.06309b998124@nixpkgs.nixlore.dev>
In-Reply-To: <241869@nixpkgs.nixlore.dev>
References: <241869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241869/commits/06309b998124440cca7bf7f8e02a36405a045e88
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/psutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/psutils/default.nix b/pkgs/tools/typesetting/psutils/default.nix
index f0f44881a1ec..3ff93ad23011 100644
--- a/pkgs/tools/typesetting/psutils/default.nix
+++ b/pkgs/tools/typesetting/psutils/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
     description = "Collection of useful utilities for manipulating PS documents";
     homepage = "http://knackered.knackered.org/angus/psutils/";
     license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
   };
 }
