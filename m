From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yojimbo: 1.1 -> 4.6.2
Date: Thu, 28 Oct 2021 00:52:15 +0000
Message-ID: <143259.patch.18f50a499e37@nixpkgs.nixlore.dev>
In-Reply-To: <143259@nixpkgs.nixlore.dev>
References: <143259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143259/commits/18f50a499e37ee0fac69e29465827bc0cf2b53d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/yojimbo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/yojimbo/default.nix b/pkgs/development/libraries/yojimbo/default.nix
index b72820c77a68..a8253cf60fa2 100644
--- a/pkgs/development/libraries/yojimbo/default.nix
+++ b/pkgs/development/libraries/yojimbo/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "yojimbo";
-  version = "1.1";
+  version = "4.6.2";
 
   src = fetchFromGitHub {
     owner = "networkprotocol";
     repo = "yojimbo";
     rev = "e02219c102d9b440290539036992d77608eab3b0";
-    sha256 = "0jn25ddv73hwjals883a910m66kwj6glxxhnmn96bpzsvsaimnkr";
+    sha256 = "sha256-edoald7632WSrRb2Tp+RfBpTQUhqIKSpkhyOs1srwko=";
     fetchSubmodules = true;
   };
 
