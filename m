From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/flask-gravatar/default.nix
Date: Sun, 16 Jan 2022 13:24:51 +0000
Message-ID: <155214.patch.aad4d13f529e@nixpkgs.nixlore.dev>
In-Reply-To: <155214@nixpkgs.nixlore.dev>
References: <155214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155214/commits/aad4d13f529e01942dbe9891c3b10d2d2e6e7615
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-gravatar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
index 8d56c1238acf..c0bbf7d01467 100644
--- a/pkgs/development/python-modules/flask-gravatar/default.nix
+++ b/pkgs/development/python-modules/flask-gravatar/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
     sha256 = "YGZfMcLGEokdto/4Aek+06CIHGyOw0arxk0qmSP1YuE=";
   };
 
-
   postPatch = ''
     sed -i setup.py \
      -e "s|tests_require=tests_require,||g" \
