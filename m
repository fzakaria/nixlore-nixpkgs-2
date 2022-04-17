From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quicktemplate: 1.6.3 -> 1.7.0
Date: Sun, 17 Apr 2022 21:26:14 +0000
Message-ID: <169112.patch.ef655236aa1b@nixpkgs.nixlore.dev>
In-Reply-To: <169112@nixpkgs.nixlore.dev>
References: <169112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169112/commits/ef655236aa1b205c9b5003bb63d7005e4d5bec28
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/quicktemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/quicktemplate/default.nix b/pkgs/development/tools/quicktemplate/default.nix
index 747a82740f46..ff333d2be18c 100644
--- a/pkgs/development/tools/quicktemplate/default.nix
+++ b/pkgs/development/tools/quicktemplate/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "quicktemplate";
-  version = "1.6.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "valyala";
     repo = "quicktemplate";
     rev = "v${version}";
-    sha256 = "mQhrQcKRDtcXha7FIwCIUwWfoPGIJ5YLbA4HdatIdn8=";
+    sha256 = "0xzsvhpllmzmyfg8sj1dpp02826j1plmyrdvqbwryzhf2ci33nqr";
   };
 
   vendorSha256 = null;
