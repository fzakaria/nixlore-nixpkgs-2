From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procps-ng: 4.0.7 -> 4.0.8
Date: Sun, 13 Dec 2026 00:24:00 +0000
Message-ID: <601612.patch.c9f630ae2557@nixpkgs.nixlore.dev>
In-Reply-To: <601612@nixpkgs.nixlore.dev>
References: <601612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601612/commits/c9f630ae255781ff86d007bb57167643dcb9e784
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/procps-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/procps-ng/package.nix b/pkgs/by-name/pr/procps-ng/package.nix
index 78374bdbbfb1..fd6cfe5c6443 100644
--- a/pkgs/by-name/pr/procps-ng/package.nix
+++ b/pkgs/by-name/pr/procps-ng/package.nix
@@ -23,12 +23,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "procps";
-  version = "4.0.7";
+  version = "4.0.8";
 
   # The project's releases are on SF, but git repo on gitlab.
   src = fetchurl {
     url = "mirror://sourceforge/procps-ng/procps-ng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nSAh9HpFAcZnhiyZQqktGVNpSyHRG80XAug+tZTj1n0=";
+    hash = "sha256-qAmjcaVoo119gnq1hQYeDOo0Sylnw6+GTP09O6PC0LM=";
   };
 
   outputs = [
