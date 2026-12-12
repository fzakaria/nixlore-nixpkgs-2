From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betteralign: 0.16.1 -> 0.16.2
Date: Sat, 12 Dec 2026 21:08:23 +0000
Message-ID: <601537.patch.6bf8c78b4c95@nixpkgs.nixlore.dev>
In-Reply-To: <601537@nixpkgs.nixlore.dev>
References: <601537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601537/commits/6bf8c78b4c95e5ac9b47d7c67e3c85b5a3849868
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212210823.kMH3wxTzf_eQRaYxxFD8G99DVjOPpXmBKtjISNQY7cs@z>

---
 pkgs/by-name/be/betteralign/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
index 6ef6d3df1f85..a6308de7a94c 100644
--- a/pkgs/by-name/be/betteralign/package.nix
+++ b/pkgs/by-name/be/betteralign/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betteralign";
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "dkorunic";
     repo = "betteralign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHF9tr7DalJDmwv3ews7diHjqWUrbb2yl6A+PUgE8+U=";
+    hash = "sha256-hVQUzq9A/Th6BiW5PGHWNyTvO4RC5TKf6TeojsuTNDY=";
 
     # Trick for getting accurate commit, source date and timestamp for ldflags
     # Required by upstream https://github.com/dkorunic/betteralign/blob/346baa9c9dd024bfe55302c9d7d0ca46b2734c1c/.goreleaser.yml
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-QRBPtgTIVVm3DuU8GfBmvur9o4srO3sLGATim4uHY1o=";
+  vendorHash = "sha256-oD/vjHnloVGV4I9G/6fADGAkxLehp8JRXsGUfwdRCVY=";
 
   env.CGO_ENABLED = 0;
 
