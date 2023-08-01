From: "Leo" <leo@steamr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge 114.0.1823.79 -> 115.0.190.188
Date: Tue, 01 Aug 2023 20:04:26 +0000
Message-ID: <246633.patch.974c1466b36a@nixpkgs.nixlore.dev>
In-Reply-To: <246633@nixpkgs.nixlore.dev>
References: <246633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246633/commits/974c1466b36af5f317e7eec395f17d4a22ce2632
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index d4d2eaf483c7..214bda1c202d 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,9 +1,9 @@
 {
   stable = import ./browser.nix {
     channel = "stable";
-    version = "114.0.1823.79";
+    version = "115.0.1901.188";
     revision = "1";
-    sha256 = "sha256-FyEsIGwGDzX22scKd8L67uw5ipqN1e9CrC+qACRBZRg=";
+    sha256 = "sha256-0xf2d2wxc2hjxz070nkrbgsszylwhck6x655ginjmh0qm76kf4wr";
   };
   beta = import ./browser.nix {
     channel = "beta";
