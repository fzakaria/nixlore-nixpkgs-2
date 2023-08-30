From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfram-engine: add 13.3.0
Date: Wed, 30 Aug 2023 14:12:33 +0000
Message-ID: <252357.patch.7209bb10582c@nixpkgs.nixlore.dev>
In-Reply-To: <252357@nixpkgs.nixlore.dev>
References: <252357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252357/commits/7209bb10582cd86ac2e329435dd5e66b05c21151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/wolfram-engine/l10ns.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/math/wolfram-engine/l10ns.nix b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
index 5a2963301603e..ae1886bae1543 100644
--- a/pkgs/applications/science/math/wolfram-engine/l10ns.nix
+++ b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
@@ -7,6 +7,13 @@
 let allVersions = with lib; flip map
   # N.B. Versions in this list should be ordered from newest to oldest.
   [
+    {
+      version = "13.3.0";
+      lang = "en";
+      language = "English";
+      sha256 = "96106ac8ed6d0e221a68d846117615c14025320f927e5e0ed95b1965eda68e31";
+      installer = "WolframEngine_13.3.0_LINUX.sh";
+    }
     {
       version = "13.2.0";
       lang = "en";
