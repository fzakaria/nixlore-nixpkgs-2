From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: fix url
Date: Fri, 07 May 2021 20:01:33 +0000
Message-ID: <122102.patch.4ed6322a6019@nixpkgs.nixlore.dev>
In-Reply-To: <122102@nixpkgs.nixlore.dev>
References: <122102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122102/commits/4ed6322a60193d71bad0ac73d01fe3b196c11eba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/masterpdfeditor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index d541c5e1289a..4fc1bda3a9d1 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "5.6.09";
 
   src = fetchurl {
-    url = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.amd64.tar.gz";
+    url = "https://code-industry.ru/public/master-pdf-editor-${version}-qt5.amd64.tar.gz";
     sha256 = "0v9j6fwr0xl03kr77vf4wdb06zlplmn4mr3jyzxhvs8a77scmfzb";
   };
 
