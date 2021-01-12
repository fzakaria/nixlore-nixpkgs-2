From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-linter: fix build
Date: Tue, 12 Jan 2021 04:44:13 +0000
Message-ID: <109081.patch.0ef1da237eeb@nixpkgs.nixlore.dev>
In-Reply-To: <109081@nixpkgs.nixlore.dev>
References: <109081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109081/commits/0ef1da237eeb62bd65bbb882e08d3fd9ec2342d1
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/nix-linter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/nix-linter/default.nix b/pkgs/development/tools/analysis/nix-linter/default.nix
index 138933ebb57f..c0ed3e0a66fc 100644
--- a/pkgs/development/tools/analysis/nix-linter/default.nix
+++ b/pkgs/development/tools/analysis/nix-linter/default.nix
@@ -40,8 +40,8 @@ mkDerivation rec {
   patches = [
     # raise upper bound on hnix https://github.com/Synthetica9/nix-linter/pull/46
     (fetchpatch {
-      url = "https://github.com/Synthetica9/nix-linter/commit/b406024e525977b3c69d78d6a94a683e2ded121f.patch";
-      sha256 = "0viwbprslcmy70bxy3v27did79nqhlc0jcx4kp0lycswaccvnp1j";
+      url = "https://patch-diff.githubusercontent.com/raw/Synthetica9/nix-linter/pull/46.patch";
+      sha256 = "1ck1y3809bz7i6sx7whyay1bj8sjb1fh5qikca7wgcbsmzws2vqq";
     })
   ];
 
