From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] revert wrong suggestion
Date: Sat, 07 May 2022 17:55:20 +0000
Message-ID: <171979.patch.6febf755ed9c@nixpkgs.nixlore.dev>
In-Reply-To: <171979@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979/commits/6febf755ed9c323896a6a6d510795aad6cf304c5
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportengine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
index d64f0a3a93ab..e3b89782f1a8 100644
--- a/pkgs/development/python-modules/reportengine/default.nix
+++ b/pkgs/development/python-modules/reportengine/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     sha256 = "eb612994b7f364e872301b4569b544648e95e587d803284ddb5610efc8f2170f";
   };
 
-  nativeBuildInputs = [ flit ];
+  buildInputs = [ flit ];
 
   propagatedBuildInputs = [
     jinja2
