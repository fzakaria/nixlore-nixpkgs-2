From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gost: 2.11.1 -> 2.11.5
Date: Sun, 29 Jan 2023 20:14:07 +0000
Message-ID: <213437.patch.8fe6493ad820@nixpkgs.nixlore.dev>
In-Reply-To: <213437@nixpkgs.nixlore.dev>
References: <213437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213437/commits/8fe6493ad82081eb134f05b4d3d709b7a3d5b870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gost/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/gost/default.nix b/pkgs/tools/networking/gost/default.nix
index 0c12652586be..f36ee2d3e206 100644
--- a/pkgs/tools/networking/gost/default.nix
+++ b/pkgs/tools/networking/gost/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "gost";
-  version = "2.11.1";
+  version = "2.11.5";
 
   src = fetchFromGitHub {
     owner = "ginuerzh";
     repo = "gost";
     rev = "v${version}";
-    sha256 = "1mxgjvx99bz34f132827bqk56zgvh5rw3h2xmc524wvx59k9zj2a";
+    sha256 = "sha256-UBjrWeBw9+qKQ/+1T1W/3e0vrigp540URIyM2d9iCE8=";
   };
 
-  vendorSha256 = "1cgb957ipkiix3x0x84c77a1i8l679q3kqykm1lhb4f19x61dqjh";
+  vendorHash = "sha256-lA4uW0cc0XqU9pjVEMapFLb3eD20Lea9PbkgL3sjJns=";
 
   postPatch = ''
     substituteInPlace http2_test.go \
