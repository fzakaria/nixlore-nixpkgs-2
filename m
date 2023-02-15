From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.awswrangler: relax pyarrow dependency
Date: Wed, 15 Feb 2023 15:41:57 +0000
Message-ID: <216494.patch.ff5fd91d0438@nixpkgs.nixlore.dev>
In-Reply-To: <216494@nixpkgs.nixlore.dev>
References: <216494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216494/commits/ff5fd91d043837abc3836a4b3978639be76e2fe2
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awswrangler: pyarrow<10.1.0
nixpkgs: pyarrow==11.0.0
---
 pkgs/development/python-modules/awswrangler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/awswrangler/default.nix b/pkgs/development/python-modules/awswrangler/default.nix
index f1b937f3ecdc..cfd7b7084822 100644
--- a/pkgs/development/python-modules/awswrangler/default.nix
+++ b/pkgs/development/python-modules/awswrangler/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     "numpy"
     "pandas"
     "pg8000"
+    "pyarrow"
   ];
 
   nativeCheckInputs = [ moto pytestCheckHook ];
