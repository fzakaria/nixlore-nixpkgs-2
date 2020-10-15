From: "Alessandro Marrella" <amarrella@earnestresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eksctl: 0.27.0 -> 0.29.2
Date: Thu, 15 Oct 2020 12:52:47 +0000
Message-ID: <100594.patch.96d90bf661b6@nixpkgs.nixlore.dev>
In-Reply-To: <100594@nixpkgs.nixlore.dev>
References: <100594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100594/commits/96d90bf661b66569a9e52f2001ddaef4333017c1
X-GitHub-Login: amarrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/eksctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
index 74cc3f3f1711..16c4c9ca5d37 100644
--- a/pkgs/tools/admin/eksctl/default.nix
+++ b/pkgs/tools/admin/eksctl/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "eksctl";
-  version = "0.27.0";
+  version = "0.29.2";
 
   src = fetchFromGitHub {
     owner = "weaveworks";
     repo = pname;
     rev = version;
-    sha256 = "1yclffhr76jd5rzqi37bpdj524lmywmgcfr9r0ahacfkp1hxdn3v";
+    sha256 = "1vmikblhr2r5vjq3mg8dmkz7i9y8560hnjq3ymmvinz644w19zp2";
   };
 
-  vendorSha256 = "133g2d7l1szmpxjdg28yjm3pw6galwq8948rvalnh932kxngkxys";
+  vendorSha256 = "1lhs1h0x3ryq0bd5w9ny7i2j9d0x2904br1vlxy677w2xsa9213p";
 
   doCheck = false;
 
