From: "Greg Hale" <imalsogreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassowary: 0.7.0 -> 0.10.0
Date: Thu, 04 Jun 2020 02:39:27 +0000
Message-ID: <89452.patch.cc3501e60325@nixpkgs.nixlore.dev>
In-Reply-To: <89452@nixpkgs.nixlore.dev>
References: <89452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89452/commits/cc3501e603253ddce4ef0c77148a8734093a4960
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cassowary/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/cassowary/default.nix b/pkgs/tools/networking/cassowary/default.nix
index be1df3394396..ce52c3a0ffff 100644
--- a/pkgs/tools/networking/cassowary/default.nix
+++ b/pkgs/tools/networking/cassowary/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "cassowary";
-  version = "0.7.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "rogerwelin";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0p5vcs25h5nj36dm9yjmdjymcq0zldm3zlqfppxcjx862h48k8zj";
+    sha256 = "06yq3qrl6dzy93l18r0xbr3fr3v6zakva806svp6bw3qgpn7c0h2";
   };
 
-  vendorSha256 = "1m5jaqf5jrib415k0i7w6rf5bjjwfn572wk94jwfpwjcbbvh8fck";
+  vendorSha256 = "1r5zgr971sakqnvn56h92bbndhway4vn080fhjcz6zjgcmlcdb24";
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
 
