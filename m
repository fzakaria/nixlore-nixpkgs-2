From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3.pkgs.coqui-trainer: build on python3.10
Date: Mon, 27 Jun 2022 21:19:10 +0000
Message-ID: <179381.patch.db615de4de2f@nixpkgs.nixlore.dev>
In-Reply-To: <179381@nixpkgs.nixlore.dev>
References: <179381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179381/commits/db615de4de2ff5327ffa7cf129e7ff9909e2ce65
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coqui-trainer/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/coqui-trainer/default.nix b/pkgs/development/python-modules/coqui-trainer/default.nix
index 62d49d2aba0a..a653370ad838 100644
--- a/pkgs/development/python-modules/coqui-trainer/default.nix
+++ b/pkgs/development/python-modules/coqui-trainer/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage {
   inherit pname version;
   format = "pyproject";
 
-  disabled = pythonAtLeast "3.10"; # https://github.com/coqui-ai/Trainer/issues/22
-
   src = fetchFromGitHub {
     owner = "coqui-ai";
     repo = "Trainer";
