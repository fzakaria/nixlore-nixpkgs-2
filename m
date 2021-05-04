From: "David Birks" <david@birks.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tf2pulumi: 0.10.0 -> 0.11.0
Date: Tue, 04 May 2021 18:24:12 +0000
Message-ID: <121725.patch.168f312c4085@nixpkgs.nixlore.dev>
In-Reply-To: <121725@nixpkgs.nixlore.dev>
References: <121725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121725/commits/168f312c4085c396538ec5701080da87e543964e
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tf2pulumi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/tf2pulumi/default.nix b/pkgs/development/tools/tf2pulumi/default.nix
index 9dc40913771b..86aabff2bc85 100644
--- a/pkgs/development/tools/tf2pulumi/default.nix
+++ b/pkgs/development/tools/tf2pulumi/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "tf2pulumi";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "tf2pulumi";
     rev = "v${version}";
-    sha256 = "199c4hd236mfz9c44rpzpbr3w3fjj8pbw656jd9k3v2igzw942c7";
+    sha256 = "0dd44z78iqh9asa2jh9am2z5fbmn0gch7lfij3h9ngia25h5fpsb";
   };
 
-  vendorSha256 = "1cwyag67q0361szfjv1cyi51cg1bbmkpy34y33hn53aa55pkm1fw";
+  vendorSha256 = "17rn0pshfm4mpqxk3klni4qrw4rvz8vi42s5kidblpf576n0vj62";
 
   buildFlagsArray = ''
     -ldflags=-s -w -X=github.com/pulumi/tf2pulumi/version.Version=${src.rev}
