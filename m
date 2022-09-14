From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agi: 3.2.0-dev-20220831 -> 3.2.0-dev-20220913
Date: Wed, 14 Sep 2022 19:34:04 +0000
Message-ID: <191224.patch.8c898eff89e6@nixpkgs.nixlore.dev>
In-Reply-To: <191224@nixpkgs.nixlore.dev>
References: <191224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191224/commits/8c898eff89e6af49fb9eef7fbd1828e8a9c698ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/agi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/agi/default.nix b/pkgs/tools/graphics/agi/default.nix
index 0fb548fa34f2..aa727c7bf882 100644
--- a/pkgs/tools/graphics/agi/default.nix
+++ b/pkgs/tools/graphics/agi/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "agi";
-  version = "3.2.0-dev-20220831";
+  version = "3.2.0-dev-20220913";
 
   src = fetchzip {
     url = "https://github.com/google/agi-dev-releases/releases/download/v${version}/agi-${version}-linux.zip";
-    sha256 = "sha256-pAPYIhNqr7TpVDnHhRVGkd6HCqu945OCXa5dpGi2UhU=";
+    sha256 = "sha256-YYIDrzLqYn5guEMAk+FEjJDcofpEhtFCvcAcbuep6hY=";
   };
 
   nativeBuildInputs = [
