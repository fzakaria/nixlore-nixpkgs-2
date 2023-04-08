From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebas@zaffarano.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: 4.7 -> 4.8
Date: Sat, 08 Apr 2023 13:42:44 +0000
Message-ID: <225293.patch.72f04d624c28@nixpkgs.nixlore.dev>
In-Reply-To: <225293@nixpkgs.nixlore.dev>
References: <225293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225293/commits/72f04d624c2844ea70390cf9362914db3154b45e
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/buku/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
index 249288c77c16..ab047e080986 100644
--- a/pkgs/applications/misc/buku/default.nix
+++ b/pkgs/applications/misc/buku/default.nix
@@ -8,7 +8,6 @@ let
     flask-api
     flask-bootstrap
     flask-paginate
-    flask-reverse-proxy-fix
     flask-wtf
     arrow
     werkzeug
@@ -18,20 +17,20 @@ let
   ];
 in
 with python3.pkgs; buildPythonApplication rec {
-  version = "4.7";
+  version = "4.8";
   pname = "buku";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "buku";
     rev = "v${version}";
-    sha256 = "sha256-7piJK1hz9h6EWiU/q5MAS1PSvHFxnW7rZBKxq+wda1c=";
+    sha256 = "sha256-kPVlfTYUusf5CZnKB53WZcCHo3MEnA2bLUHTRPGPn+8=";
   };
 
   nativeCheckInputs = [
     hypothesis
     pytest
-    pytest-vcr
+    pytest-recording
     pyyaml
     mypy-extensions
     click
