From: "Jack Gerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fix trailing whitespace
Date: Wed, 09 Nov 2022 16:40:14 +0000
Message-ID: <200407.patch.944670271c28@nixpkgs.nixlore.dev>
In-Reply-To: <200407@nixpkgs.nixlore.dev>
References: <200407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200407/commits/944670271c2892c4ada8cfa5241b29d8b40407f9
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/vowpal-wabbit/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
index f00154fc6cba..3f20c945861b 100644
--- a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
+++ b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-iSsxpeTRZjIhZaYBeoKLHl9j1aBIXWjONmAInmKvU/I=";
   };
-  
+
   patches = [
     (fetchpatch {
       url = "https://github.com/VowpalWabbit/vowpal_wabbit/commit/0cb410dfc885ca1ecafd1f8a962b481574fb3b82.patch";
