From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosign: 0.3.1 -> 0.4.0
Date: Wed, 05 May 2021 06:45:26 +0000
Message-ID: <121773.patch.6c6413ff7ecc@nixpkgs.nixlore.dev>
In-Reply-To: <121773@nixpkgs.nixlore.dev>
References: <121773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121773/commits/6c6413ff7ecc61b46ee0be06494b1def53fb7e38
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/sigstore/cosign/releases/tag/v0.4.0
---
 pkgs/tools/security/cosign/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
index eb33d7dbb5f1..fe97a0ab8ba2 100644
--- a/pkgs/tools/security/cosign/default.nix
+++ b/pkgs/tools/security/cosign/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "cosign";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1gfzard6bh78xxgjk14c9zmdplppkcjqxhvfazcbv8qppjl2pbbd";
+    sha256 = "0glpr2mnfv79f1mnkpk3xvfqmc2fx0brzm6l8ny077v3af5xb3fx";
   };
 
   buildInputs =
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  vendorSha256 = "15163v484rv08rn439y38r9spyqn3lf4q4ly8xr18nnf4bs3h6y2";
+  vendorSha256 = "0r09iwac02zlblfwmwq9jz06agdy5zxlh4i5d67cxliynkzf0a74";
 
   subPackages = [ "cmd/cosign" ];
 
