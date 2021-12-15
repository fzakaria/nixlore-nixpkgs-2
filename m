From: "bbaros" <boki@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Strip whitespaces.
Date: Wed, 15 Dec 2021 23:55:44 +0000
Message-ID: <150914.patch.f6b9f97081d8@nixpkgs.nixlore.dev>
In-Reply-To: <150914@nixpkgs.nixlore.dev>
References: <150914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150914/commits/f6b9f97081d8f9cd017d342a40f68d28b948444c
X-GitHub-Login: bbaros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/streamlit/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
index 67c02bee35d2..c353fc0c4080 100644
--- a/pkgs/applications/science/machine-learning/streamlit/default.nix
+++ b/pkgs/applications/science/machine-learning/streamlit/default.nix
@@ -1,7 +1,7 @@
 {   lib, buildPythonApplication, fetchPypi
   , altair, astor, base58, blinker, click, cachetools, GitPython, pillow, protobuf
   , pyarrow, pydeck, pympler, requests, toml, tornado, tzlocal, validators, watchdog
-  , jinja2, setuptools 
+  , jinja2, setuptools
 }:
 
 buildPythonApplication rec {
@@ -21,7 +21,7 @@ buildPythonApplication rec {
     pushd unpacked/${pname}-${version}
 
     substituteInPlace ${pname}-${version}.dist-info/METADATA \
-      --replace "click (<8.0,>=7.0)" "click" 
+      --replace "click (<8.0,>=7.0)" "click"
 
     popd
     wheel pack ./unpacked/${pname}-${version}
@@ -31,7 +31,7 @@ buildPythonApplication rec {
   propagatedBuildInputs = [
     altair astor base58 blinker click cachetools GitPython pillow protobuf
     pyarrow pydeck pympler requests toml tornado tzlocal validators watchdog
-    jinja2 setuptools 
+    jinja2 setuptools
   ];
 
   postInstall = ''
