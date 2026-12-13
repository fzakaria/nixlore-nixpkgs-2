From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] losslesscut: fix unstable version commit date (3.70.2-unstable-2026-10-24 -> 3.70.2-unstable-2026-10-29)
Date: Sun, 13 Dec 2026 23:28:52 +0000
Message-ID: <602117.patch.1a8b2acd8cf4@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117/commits/1a8b2acd8cf443da9ca522170ba9fec977a6d793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 89284c0148c9..65da1369b3c3 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
-  version = "3.70.2-unstable-2026-10-24";
+  version = "3.70.2-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "mifi";
