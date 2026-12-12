From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] google-drive-ocamlfuse: enable structuredAttrs
Date: Sat, 12 Dec 2026 23:12:53 +0000
Message-ID: <601585.patch.956b70c29e99@nixpkgs.nixlore.dev>
In-Reply-To: <601585@nixpkgs.nixlore.dev>
References: <601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601585/commits/956b70c29e990834b135119841f44b7ced77fce5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/google-drive-ocamlfuse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 19c305a9dd2e..542a1bcc5a99 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -36,6 +36,7 @@ buildDunePackage (finalAttrs: {
     otoml
     tiny_httpd
   ];
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://github.com/astrada/google-drive-ocamlfuse/";
