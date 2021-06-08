From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocryptfs: 1.8.0 -> 2.0.1
Date: Tue, 08 Jun 2021 04:17:14 +0000
Message-ID: <126155.patch.bee48995528d@nixpkgs.nixlore.dev>
In-Reply-To: <126155@nixpkgs.nixlore.dev>
References: <126155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126155/commits/bee48995528db677ee021024f49ff90aa8f7e96e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/gocryptfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
index b8b330c129a0..fae7bb304542 100644
--- a/pkgs/tools/filesystems/gocryptfs/default.nix
+++ b/pkgs/tools/filesystems/gocryptfs/default.nix
@@ -8,17 +8,17 @@
 
 buildGoModule rec {
   pname = "gocryptfs";
-  version = "1.8.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "rfjakob";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1acalwrr5xqhpqca3gypj0s68w6vpckxmg5z5gfgh8wx6nqx4aw9";
+    sha256 = "sha256-dwJLFS0Nv9Dm3mr2A2lECnL5h/W56LzvBpFXVH19KnI=";
   };
 
   runVend = true;
-  vendorSha256 = "0z3y51sgr1rmr23jpc5h5d5lw14p3qzv48rc7zj7qa4rd5cfhsgi";
+  vendorSha256 = "sha256-1a/PqHSXptwxwcgOtmDNsv1kADT6Uf1lwQYaQU/NIBg=";
 
   nativeBuildInputs = [ pandoc pkg-config ];
   buildInputs = [ openssl ];
