From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ucblogo: use fetchgit instead of fetchGit.
Date: Tue, 06 Dec 2022 07:59:58 +0000
Message-ID: <204748.patch.9e90bc9b5561@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/9e90bc9b556165465b13afebe6e5ac6da5dbbe12
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ucblogo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
index e385a1f0f51c..17150612cd07 100644
--- a/pkgs/development/interpreters/ucblogo/default.nix
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -13,7 +13,7 @@
 stdenv.mkDerivation {
   pname = "ucblogo";
   version = "6.2.2";
-  src = builtins.fetchGit {
+  src = builtins.fetchgit {
     rev = "0ba6ad1629f94a89f98e2bf884c1388c6ee78b6d";
     ref = "master";
     url = "https://github.com/jrincayc/ucblogo-code.git";
