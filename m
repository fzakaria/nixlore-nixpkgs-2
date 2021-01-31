From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.tensorflow: 2020-05-22 -> 2020-11-14
Date: Sun, 31 Jan 2021 06:50:24 +0000
Message-ID: <111399.patch.b786d0af7aef@nixpkgs.nixlore.dev>
In-Reply-To: <111399@nixpkgs.nixlore.dev>
References: <111399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111399/commits/b786d0af7aefda2a8276716d0e806abaf6b5ff78
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build, adds support for TF 2.3
---
 pkgs/development/haskell-modules/configuration-tensorflow.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 4848cb6111f0..5520ff309b6e 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -11,8 +11,8 @@ let
   tensorflow-haskell = pkgs.fetchFromGitHub {
     owner = "tensorflow";
     repo = "haskell";
-    rev = "568c9b6f03e5d66a25685a776386e2ff50b61aa9";
-    sha256 = "0v58zhqipa441hzdvp9pwgv6srir2fm7cp0bq2pb5jl1imwyd37h";
+    rev = "6b19e5472211805db0daae8df09f77d37e111659";
+    sha256 = "0k49agn4d5h0fb4hdvlg6l31bapm92fbvb8y5ahi2927rc21z75z";
     fetchSubmodules = true;
   };
 
