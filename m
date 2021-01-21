From: "Aurelio Jargas" <verde@aurelio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txt2tags: fix broken download URL
Date: Thu, 21 Jan 2021 22:05:44 +0000
Message-ID: <110396.patch.b6cf897d271a@nixpkgs.nixlore.dev>
In-Reply-To: <110396@nixpkgs.nixlore.dev>
References: <110396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110396/commits/b6cf897d271a73ad3cc7184f4abcbe606ec49e46
X-GitHub-Login: aureliojargas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Code is not accessible for some time now.
The txt2tags project has moved to GitHub.
---
 pkgs/tools/text/txt2tags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/txt2tags/default.nix b/pkgs/tools/text/txt2tags/default.nix
index f70ad1710e29..cd8822c306ab 100644
--- a/pkgs/tools/text/txt2tags/default.nix
+++ b/pkgs/tools/text/txt2tags/default.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   '';
 
   src = fetchurl {
-    url = "http://txt2tags.googlecode.com/files/${pname}-${version}.tgz";
-    sha256 = "0p5hql559pk8v5dlzgm75yrcxwvz4z30f1q590yzng0ghvbnf530";
+    url = "https://github.com/txt2tags/old/raw/master/${pname}-${version}.tgz";
+    sha256 = "601467d7860f3cfb3d48050707c6277ff3ceb22fa7be4f5bd968de540ac5b05c";
   };
 
   meta = {
