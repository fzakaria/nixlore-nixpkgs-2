From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.5.11 -> 0.5.12
Date: Sun, 02 May 2021 05:31:17 +0000
Message-ID: <121472.patch.6f114a4a0db1@nixpkgs.nixlore.dev>
In-Reply-To: <121472@nixpkgs.nixlore.dev>
References: <121472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121472/commits/6f114a4a0db16a83311595206eb7e7101f9bc960
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 14a50dbeb9e8..97873bf65376 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   name = "xplr";
-  version = "0.5.10";
+  version = "0.5.11";
 
   src = fetchFromGitHub {
     owner = "sayanarijit";
     repo = name;
     rev = "v${version}";
-    sha256 = "1gy0iv39arq2ri57iqsycp1sfnn1yafnhblr7p1my2wnmqwmd4qw";
+    sha256 = "131ahsl3vc0q0bwmcxj82rd3bfmbd8hmr8igkph2qsdj0qyzajx4";
   };
 
-  cargoSha256 = "01b4dlbakkdn3pfyyphabzrmqyp7fjy6n1nfk38z3zap5zvx8ipl";
+  cargoSha256 = "1ndpg9hvs88vx7dcvqznppzkdm60q4s68k5c9dsmbw9a4wr3irln";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
