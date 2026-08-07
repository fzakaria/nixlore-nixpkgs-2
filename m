From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] ledger-udev-rules: fix version date
Date: Fri, 07 Aug 2026 01:27:24 +0000
Message-ID: <550063.patch.7ff41991f25c@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/7ff41991f25c67ebdd9548126fe1fa828505b4da
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LedgerHQ/udev-rules/commit/f474382e370c9fa2a2207e6e675b9b364441aed7 was made at 2024-02-21
---
 pkgs/by-name/le/ledger-udev-rules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/ledger-udev-rules/package.nix b/pkgs/by-name/le/ledger-udev-rules/package.nix
index ab6b16ccb9e7..587d46488b4f 100644
--- a/pkgs/by-name/le/ledger-udev-rules/package.nix
+++ b/pkgs/by-name/le/ledger-udev-rules/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "ledger-udev-rules";
-  version = "0-unstable-2024-02-12";
+  version = "0-unstable-2024-02-21";
 
   src = fetchFromGitHub {
     owner = "LedgerHQ";
