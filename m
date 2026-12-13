From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmtisobmff: 1.0.4 -> 1.1.0
Date: Sun, 13 Dec 2026 10:04:30 +0000
Message-ID: <601768.patch.b7efaa3d0018@nixpkgs.nixlore.dev>
In-Reply-To: <601768@nixpkgs.nixlore.dev>
References: <601768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601768/commits/b7efaa3d00184e861d588d7f09d64b96ede8a7f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmtisobmff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmtisobmff/package.nix b/pkgs/by-name/mm/mmtisobmff/package.nix
index feba69a6f5ca..87e66bea4d58 100644
--- a/pkgs/by-name/mm/mmtisobmff/package.nix
+++ b/pkgs/by-name/mm/mmtisobmff/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmtisobmff";
-  version = "1.0.4";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Fraunhofer-IIS";
     repo = "mmtisobmff";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-2W5H4GfJu2tOOWp8x1z1DJe5yJ3htc0o8nIeEdwiMd4=";
+    hash = "sha256-PnPLFUZXoTdQAGPv6Z2IE7VvPYFimC3o/sRyDWx5M8Q=";
   };
 
   __structuredAttrs = true;
