From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/rouge-score/default.nix
Date: Mon, 01 May 2023 01:38:31 +0000
Message-ID: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
In-Reply-To: <229208@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208/commits/ed70c1547b2fa158c2918f8312ed41c653634084
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/rouge-score/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
index cae33d17126b..09d2bcc1dc81 100644
--- a/pkgs/development/python-modules/rouge-score/default.nix
+++ b/pkgs/development/python-modules/rouge-score/default.nix
@@ -19,7 +19,7 @@ let
     hash = "sha256-ojqk6U2caS7Xz4iGUC9aQVHrKb2QNvMlPuQAL/jJat0=";
   };
 in buildPythonPackage rec {
-  pname = "rouge_score";
+  pname = "rouge-score";
   version = "0.1.2";
   format = "setuptools";
   disabled = pythonOlder "3.7";
