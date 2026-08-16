From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckbcomp: 1.242 -> 1.250
Date: Sun, 16 Aug 2026 21:38:12 +0000
Message-ID: <553452.patch.56a47ca8b528@nixpkgs.nixlore.dev>
In-Reply-To: <553452@nixpkgs.nixlore.dev>
References: <553452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553452/commits/56a47ca8b528d3ba261448ac6161c754f4a3ae91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckbcomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ck/ckbcomp/package.nix b/pkgs/by-name/ck/ckbcomp/package.nix
index 9c346c5fd636..9081d3803400 100644
--- a/pkgs/by-name/ck/ckbcomp/package.nix
+++ b/pkgs/by-name/ck/ckbcomp/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ckbcomp";
-  version = "1.242";
+  version = "1.250";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "installer-team";
     repo = "console-setup";
     rev = finalAttrs.version;
-    hash = "sha256-5PV1Mbg7ZGQsotwnBVz8DI77Y8ULCnoTANqBLlP3YrE=";
+    hash = "sha256-W39sfmpexUFVtPzZurmOsxVzuYoWr3tXEx7Yc6aquaA=";
   };
 
   buildInputs = [ perl ];
