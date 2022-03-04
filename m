From: "Aleksander Sjursen" <aleksander@intutor.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gitkraken: 8.3.1 > 8.3.2
Date: Fri, 04 Mar 2022 11:57:19 +0000
Message-ID: <162753.patch.4bd92843679a@nixpkgs.nixlore.dev>
In-Reply-To: <162753@nixpkgs.nixlore.dev>
References: <162753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162753/commits/4bd92843679a45bc6a33430c4345942d9337a72a
X-GitHub-Login: asjur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitkraken/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
index 75bbbf9d066c..73d50a71a317 100644
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -11,19 +11,19 @@ with lib;
 let
   curlWithGnuTls = curl.override { gnutlsSupport = true; opensslSupport = false; };
   pname = "gitkraken";
-  version = "8.3.1";
+  version = "8.3.2";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchzip {
       url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
-      sha256 = "1n1fd73nwr2j9g9qgcxkmwjm7529v9vn0mkjnlyx593jqcc28xl8";
+      sha256 = "0r9mmcc2j6p6dnhb4cyckmn2cgsspffh0b4wah98n4ian41nd24g";
     };
 
     x86_64-darwin = fetchzip {
       url = "https://release.axocdn.com/darwin/GitKraken-v${version}.zip";
-      sha256 = "1bx538bvl3nzk1bk7ys5wd4rdqwzdnp1zjky5hl2r96mdixgkx2c";
+      sha256 = "0y4xvz2vkkw2dkp6056j2mzwlcm1m5w58fgm639psxzfmfpk73p3";
     };
 
     aarch64-darwin = srcs.x86_64-darwin;
