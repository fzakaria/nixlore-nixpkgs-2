From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] wiretrustee: 0.2.0-beta.2 -> 0.2.0-beta.3
Date: Fri, 08 Oct 2021 21:47:55 +0000
Message-ID: <141032.patch.f8f150da6010@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/f8f150da6010a3b8bdffb8f5206861c58ca5799d
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index 721f26dce245..e6a0e0114c4f 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "wiretrustee";
-  version = "0.2.0-beta.2";
+  version = "0.2.0-beta.3";
 
   src = fetchFromGitHub {
     owner = "wiretrustee";
     repo = "wiretrustee";
     rev = "v${version}";
-    sha256 = "1d69gr71achbbcdlzy96s6f50cyfpw3a42094yyfvqjipb2jbazl";
+    sha256 = "15hf7and6gvhsmhxcx22xd0bdyqk7p914cyljs18ipbma0iiihi9";
   };
 
   vendorSha256 = "1sz5lbw0cvzspg19n45x8kx5xhs26hf2a726ls1byc6r5cg52hcw";
