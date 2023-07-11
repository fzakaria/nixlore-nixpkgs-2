From: "aditya" <bluenerd@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] microsoft-edge: 114.0.1823.24 -> 115.0.1901.165
Date: Tue, 11 Jul 2023 17:55:54 +0000
Message-ID: <242891.patch.e0879671c91d@nixpkgs.nixlore.dev>
In-Reply-To: <242891@nixpkgs.nixlore.dev>
References: <242891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242891/commits/e0879671c91d855f88c578bf3ce21470271003d8
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 39414483e2fc..9cfebb35f451 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -7,9 +7,9 @@
   };
   beta = import ./browser.nix {
     channel = "beta";
-    version = "114.0.1823.24";
+    version = "115.0.1901.165";
     revision = "1";
-    sha256 = "sha256-AT3jkuNXcVoKx98BJtONm06oO/kUyV0E7DVvkzPOfGE=";
+    sha256 = "sha256-d8351690622d8acb0b1ad2403032873633033e1b1834a690549df4fad325928c";
   };
   dev = import ./browser.nix {
     channel = "dev";
