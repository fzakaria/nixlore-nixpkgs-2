From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jquake: 1.8.1 -> 1.8.4
Date: Tue, 27 Dec 2022 20:13:27 +0000
Message-ID: <208012.patch.d50d00ef4007@nixpkgs.nixlore.dev>
In-Reply-To: <208012@nixpkgs.nixlore.dev>
References: <208012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208012/commits/d50d00ef40070a56dc5e53226b701f65b204bf37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8041433212b00eb765186f0e2e32870efa8eb08c)
---
 pkgs/applications/misc/jquake/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
index 22e6764beeba..36b301dc4310 100644
--- a/pkgs/applications/misc/jquake/default.nix
+++ b/pkgs/applications/misc/jquake/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jquake";
-  version = "1.8.1";
+  version = "1.8.4";
 
   src = fetchurl {
-    url = "https://fleneindre.github.io/downloads/JQuake_${version}_linux.zip";
-    sha256 = "sha256-fIxCcqpv0KAXUBbyinTXr/fkAcufVtpr9FUTJkXSgTs=";
+    url = "https://github.com/fleneindre/fleneindre.github.io/raw/master/downloads/JQuake_${version}_linux.zip";
+    sha256 = "sha256-oIYkYmI8uG4zjnm1Jq1mzIcSwRlKbWJqvACygQyp9sA=";
   };
 
   nativeBuildInputs = [ unzip copyDesktopItems ];
@@ -58,8 +58,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Real-time earthquake map of Japan";
     homepage = "https://jquake.net";
-    downloadPage = "https://jquake.net/?down";
-    changelog = "https://jquake.net/?docu";
+    downloadPage = "https://jquake.net/en/terms.html?os=linux&arch=any";
+    changelog = "https://jquake.net/en/changelog.html";
     maintainers = with maintainers; [ nessdoor ];
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
