From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bore: 0.3.1 -> 0.3.3
Date: Mon, 05 Jul 2021 03:28:12 +0000
Message-ID: <129295.patch.66d4af4a99f1@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295/commits/66d4af4a99f1514ce9a992aa2fbf6eb6a33becd1
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index e44a5d2266fd..9885ca8be45a 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "bore";
-  version = "0.3.1";
+  version = "0.3.3";
 
   src = fetchFromBitbucket {
     owner = "delan";
     repo = "nonymous";
     rev = version;
-    sha256 = "1xa94kqx5j24vb0nfwc4fzmr9pl6lcf2smbxwahv2yhjpl3yjlhz";
+    sha256 = "0gws1f625izrb3armh6bay1k8l9p9csl37jx03yss1r720k4vn2x";
   };
 
-  cargoSha256 = "0qsxvk77s14bxbhw8c9ixmn3glhw2w68wdz9vwcv722g04pfdwap";
+  cargoSha256 = "1n09gcp1y885lz6g2f73zw3fd0fmv7nwlvaqba2yl0kylzk7naa6";
   cargoBuildFlags = "-p ${pname}";
 
   # FIXME can’t test --all-targets and --doc in a single invocation
