From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] psol: 1.13.35.2 -> 1.14.36.1
Date: Fri, 30 Dec 2022 02:09:02 +0000
Message-ID: <208304.patch.10f68e147456@nixpkgs.nixlore.dev>
In-Reply-To: <208304@nixpkgs.nixlore.dev>
References: <208304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208304/commits/10f68e1474565671610e99816f48975e315499e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/psol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/psol/default.nix b/pkgs/development/libraries/psol/default.nix
index 6bbe426fb544..4e5ace3c016e 100644
--- a/pkgs/development/libraries/psol/default.nix
+++ b/pkgs/development/libraries/psol/default.nix
@@ -2,10 +2,10 @@
 
 fetchzip rec {
   pname = "psol";
-  version = "1.13.35.2"; # Latest stable, 2018-02-05
+  version = "1.14.36.1";
 
-  url = "https://dl.google.com/dl/page-speed/psol/${version}-x64.tar.gz";
-  sha256 = "0xi2srf9gx0x2sz9r45zb35k2n0iv457if1lqzvbanls3f935cmr";
+  url = "https://dist.apache.org/repos/dist/release/incubator/pagespeed/${version}/x64/psol-${version}-apache-incubating-x64.tar.gz";
+  sha256 = "sha256-fvpjeoEgpSbk376rT1oZrdYAtuoiePbtjEF9lO9xGWc=";
 
   meta = with lib; {
     description = "PageSpeed Optimization Libraries";
