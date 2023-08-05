From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox_decrypt: 1.1.0 -> unstable-2023-07-28
Date: Sat, 05 Aug 2023 17:02:46 +0000
Message-ID: <247355.patch.f913e2901894@nixpkgs.nixlore.dev>
In-Reply-To: <247355@nixpkgs.nixlore.dev>
References: <247355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247355/commits/f913e2901894629ac49b9417d41d46fa0719e4d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/firefox_decrypt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
index d006e3140bf8..f83a7bf6fafb 100644
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ b/pkgs/tools/security/firefox_decrypt/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonApplication rec {
   pname = "firefox_decrypt";
-  version = "1.1.0";
+  version = "unstable-2023-07-28";
 
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "unode";
     repo = pname;
-    rev = "0931c0484d7429f7d4de3a2f5b62b01b7924b49f";
-    sha256 = "sha256-9HbH8DvHzmlem0XnDbcrIsMQRBuf82cHObqpLzQxNZM=";
+    rev = "40716a68c3cee1d176d2cdf08a455066fc75a9bb";
+    sha256 = "sha256-JqtzNQrLItc68fWAnMkLHCbhhEyw1nxtod1zlqpn8mA=";
   };
 
   nativeBuildInputs = [
