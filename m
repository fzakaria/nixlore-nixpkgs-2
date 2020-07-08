From: "Diego Rodriguez" <dr.elhombrechile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eksctl: 0.22.0 --> 0.23.0
Date: Wed, 08 Jul 2020 23:45:59 +0000
Message-ID: <92753.patch.e624e035fd2d@nixpkgs.nixlore.dev>
In-Reply-To: <92753@nixpkgs.nixlore.dev>
References: <92753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92753/commits/e624e035fd2dab9ed2d17ed00c663b3bbf599dc4
X-GitHub-Login: Chili-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/eksctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
index ab309a11a6e2..bebf977991fd 100644
--- a/pkgs/tools/admin/eksctl/default.nix
+++ b/pkgs/tools/admin/eksctl/default.nix
@@ -8,10 +8,10 @@ buildGoModule rec {
     owner = "weaveworks";
     repo = pname;
     rev = version;
-    sha256 = "1l7wcx89d7nil5lbr4x2w04lwranz0z83y892v290wv2l0xnmshj";
+    sha256 = "092xpyxc6aiwjqg3386wqnhv5dh964jm934sry5sqvd9n1nf0ccy";
   };
 
-  vendorSha256 = "0fy9m72iciz5pjf2b3323brgi15w6a9fg1m1srpaiay3md87gagg";
+  vendorSha256 = "180j17g173wjb3cw0wy6qjxv137p67w10h3va3l9lgjj5hc0ahhb";
 
   subPackages = [ "cmd/eksctl" ];
 
