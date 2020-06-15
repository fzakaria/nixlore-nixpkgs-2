From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python: zigpy-homeassistant: 0.11.0 -> 0.19.0
Date: Mon, 15 Jun 2020 06:31:39 +0000
Message-ID: <90447.patch.0f6a55aec257@nixpkgs.nixlore.dev>
In-Reply-To: <90447@nixpkgs.nixlore.dev>
References: <90447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90447/commits/0f6a55aec257db09d5c839b039f853fb9c73dbdd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 726f1fde4e64..dfe1a5c547da 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -4,7 +4,7 @@
 
 buildPythonPackage rec {
   pname = "zigpy-homeassistant";
-  version = "0.11.0";
+  version = "0.19.0";
 
   nativeBuildInputs = [ pytest pytest-asyncio asynctest ];
   buildInputs = [ aiohttp pycryptodome ];
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "021wg9yhz8dsif60r8s5621mf63bsayjjb2bimhq0am03ql0fysl";
+    sha256 = "779cff7affb86b7141aa641c188342b22be0ec766adee0d180c93e74e2b10adc";
   };
 
   meta = with stdenv.lib; {
