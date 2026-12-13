From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aide: 0.19.5 -> 0.19.6
Date: Sun, 13 Dec 2026 15:23:53 +0000
Message-ID: <601896.patch.04a51c46f7bf@nixpkgs.nixlore.dev>
In-Reply-To: <601896@nixpkgs.nixlore.dev>
References: <601896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601896/commits/04a51c46f7bfd0221fbd8a080a0c6c8c9e75e996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/aide/package.nix b/pkgs/by-name/ai/aide/package.nix
index 88f413597672..7bf47c4d150e 100644
--- a/pkgs/by-name/ai/aide/package.nix
+++ b/pkgs/by-name/ai/aide/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aide";
-  version = "0.19.5";
+  version = "0.19.6";
 
   src = fetchurl {
     # We specifically want the tar.gz, so fetchFromGitHub is not suitable here
     url = "https://github.com/aide/aide/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-awBFV+lJMEjOtfqE+0S5BMFuI77YhQ3CExbnxEJHo1A=";
+    hash = "sha256-jnrGbtAC55Zn7cvcGtZpT0s4qJJpaDZ7l3iRkDEJHbs=";
   };
 
   nativeBuildInputs = [ pkg-config ];
