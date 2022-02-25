From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solr: 8.6.3 -> 8.11.1
Date: Fri, 25 Feb 2022 20:18:01 +0000
Message-ID: <161875.patch.6af2fb2254eb@nixpkgs.nixlore.dev>
In-Reply-To: <161875@nixpkgs.nixlore.dev>
References: <161875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161875/commits/6af2fb2254eb779c5a9ad7e1c76c21a4ce5db118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/solr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/solr/default.nix b/pkgs/servers/search/solr/default.nix
index 479a7616ae15..d804e95c95a5 100644
--- a/pkgs/servers/search/solr/default.nix
+++ b/pkgs/servers/search/solr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "solr";
-  version = "8.6.3";
+  version = "8.11.1";
 
   src = fetchurl {
     url = "mirror://apache/lucene/${pname}/${version}/${pname}-${version}.tgz";
-    sha256 = "0mbbmamajamxzcvdlrzx9wmv26kg9nhg9bzazk176dhhx3rjajf2";
+    sha256 = "sha256-nsVAy9jkXz0VprYVoik59eYkLKgQmZUaR9PAgseYZqk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
