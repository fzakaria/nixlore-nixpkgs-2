From: "Leo" <leo@steamr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update stable sha256 hash to SRI hash
Date: Tue, 01 Aug 2023 20:04:27 +0000
Message-ID: <246633.patch.34061e987cc4@nixpkgs.nixlore.dev>
In-Reply-To: <246633@nixpkgs.nixlore.dev>
References: <246633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246633/commits/34061e987cc445d9c5cd34f86aeb61e219a2a1c0
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/microsoft-edge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 214bda1c202d..f1427bbbf579 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -3,7 +3,7 @@
     channel = "stable";
     version = "115.0.1901.188";
     revision = "1";
-    sha256 = "sha256-0xf2d2wxc2hjxz070nkrbgsszylwhck6x655ginjmh0qm76kf4wr";
+    sha256 = "sha256-mRM3zakYwCptfKWYbiaDnPqv9Vt5WnDA7xIK1rlownU=";
   };
   beta = import ./browser.nix {
     channel = "beta";
