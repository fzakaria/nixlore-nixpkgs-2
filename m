From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamid: 0.1 -> 0.2
Date: Thu, 28 Jul 2022 17:40:24 +0000
Message-ID: <183408.patch.838487b081aa@nixpkgs.nixlore.dev>
In-Reply-To: <183408@nixpkgs.nixlore.dev>
References: <183408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183408/commits/838487b081aaca9309e408bbce8c7a349f2cd617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ftp/kamid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/ftp/kamid/default.nix b/pkgs/servers/ftp/kamid/default.nix
index 160ad87144b4..bd787665acf6 100644
--- a/pkgs/servers/ftp/kamid/default.nix
+++ b/pkgs/servers/ftp/kamid/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "kamid";
-  version = "0.1";
+  version = "0.2";
 
   src = fetchurl {
     url = "https://github.com/omar-polo/kamid/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "16gi82dgaxwy8fgg05hbam796pk51i6xlyrx8qhghi7ikxr5jd19";
+    sha256 = "sha256-23LgcZ+R6wcUz1fZA+IbhyshfQOTyiFPZ+uKVwOh680=";
   };
 
   nativeBuildInputs = [
