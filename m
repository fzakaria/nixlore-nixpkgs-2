From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: 2.0.2 -> 2.0.3
Date: Sun, 11 Sep 2022 12:11:59 +0000
Message-ID: <190775.patch.94cd95a34631@nixpkgs.nixlore.dev>
In-Reply-To: <190775@nixpkgs.nixlore.dev>
References: <190775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190775/commits/94cd95a34631fcffae58cccf1f74a055327bc60c
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/echidna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
index f6f1426ad571..ae4a75902a97 100644
--- a/pkgs/tools/security/echidna/default.nix
+++ b/pkgs/tools/security/echidna/default.nix
@@ -11,13 +11,13 @@
 }:
 mkDerivation rec {
   pname = "echidna";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "echidna";
     rev = "v${version}";
-    sha256 = "sha256-WmlQWgn4qfRmx3PdzY7wzT9AyU7Re2T1CWJ7yGjcVac=";
+    sha256 = "sha256-ZLk3K00O6aERf+G5SagDVUk1/ba9U+9n9dqCImkczJs=";
   };
 
   # NOTE: echidna is behind with aeson because of hevm, this patch updates
