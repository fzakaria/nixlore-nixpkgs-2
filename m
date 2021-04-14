From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-haskell: Unbreak / update to Tensorflow 2.4
Date: Wed, 14 Apr 2021 11:09:30 +0000
Message-ID: <119411.patch.1de01b42e0cc@nixpkgs.nixlore.dev>
In-Reply-To: <119411@nixpkgs.nixlore.dev>
References: <119411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119411/commits/1de01b42e0cce8ad6f5e04eb39b007397fac5eba
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-tensorflow.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 4848cb6111f0..4b7f925daa6d 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -11,8 +11,8 @@ let
   tensorflow-haskell = pkgs.fetchFromGitHub {
     owner = "tensorflow";
     repo = "haskell";
-    rev = "568c9b6f03e5d66a25685a776386e2ff50b61aa9";
-    sha256 = "0v58zhqipa441hzdvp9pwgv6srir2fm7cp0bq2pb5jl1imwyd37h";
+    rev = "d088e30b80f1508281e400975bec9d14b431a22c";
+    sha256 = "0lshsvajy5b67dkz0aaja4aj61q2x4dl526jx3i4c3sqjyz2vb7r";
     fetchSubmodules = true;
   };
 
