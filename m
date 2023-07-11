From: "aditya" <bluenerd@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Use SRI hashes
Date: Tue, 11 Jul 2023 17:55:57 +0000
Message-ID: <242891.patch.c9c980702f12@nixpkgs.nixlore.dev>
In-Reply-To: <242891@nixpkgs.nixlore.dev>
References: <242891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242891/commits/c9c980702f12ea6336d99d02856d49c325af9cdf
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index aa9cafd96490..d4d2eaf483c7 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -3,18 +3,18 @@
     channel = "stable";
     version = "114.0.1823.79";
     revision = "1";
-    sha256 = "sha256-17212c206c060f35f6dac70a77c2faeeec398a9a8dd5ef42ac2faa0024416518";
+    sha256 = "sha256-FyEsIGwGDzX22scKd8L67uw5ipqN1e9CrC+qACRBZRg=";
   };
   beta = import ./browser.nix {
     channel = "beta";
     version = "115.0.1901.165";
     revision = "1";
-    sha256 = "sha256-d8351690622d8acb0b1ad2403032873633033e1b1834a690549df4fad325928c";
+    sha256 = "sha256-2DUWkGItissLGtJAMDKHNjMDPhsYNKaQVJ30+tMlkow=";
   };
   dev = import ./browser.nix {
     channel = "dev";
     version = "116.0.1938.10";
     revision = "1";
-    sha256 = "sha256-3505da2e65fc02d2c458f924cc003dd177e615f970ba5c55447b4827e9f10a4e";
+    sha256 = "sha256-NQXaLmX8AtLEWPkkzAA90XfmFflwulxVRHtIJ+nxCk4=";
   };
 }
