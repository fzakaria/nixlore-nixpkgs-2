From: "Raimon Grau" <raimonster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: 1.4.193 -> 1.4.199
Date: Tue, 19 Jan 2021 10:37:51 +0000
Message-ID: <109935.patch.2a0e6ac55496@nixpkgs.nixlore.dev>
In-Reply-To: <109935@nixpkgs.nixlore.dev>
References: <109935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109935/commits/2a0e6ac55496cb08accc30bb6436b167e3710ba3
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/h2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index 51060a3ab9d9..be28578bcb0f 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -2,11 +2,11 @@
 stdenv.mkDerivation rec {
   pname = "h2";
 
-  version = "1.4.193";
+  version = "1.4.199";
 
   src = fetchzip {
-    url = "https://www.h2database.com/h2-2016-10-31.zip";
-    sha256 = "1da1qcfwi5gvh68i6w6y0qpcqp3rbgakizagkajmjxk2ryc4b3z9";
+    url = "https://h2database.com/h2-2019-03-13.zip";
+    sha256 = "0pdvbnx7nqfqs7x1zkwz2q34331l55jknpk6arf6dksvnd71hinj";
   };
 
   buildInputs = [ makeWrapper ];
