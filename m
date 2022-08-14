From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.tweepy: add missing input
Date: Sun, 14 Aug 2022 21:00:20 +0000
Message-ID: <186714.patch.9b55b79aba2e@nixpkgs.nixlore.dev>
In-Reply-To: <186714@nixpkgs.nixlore.dev>
References: <186714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186714/commits/9b55b79aba2e77c12e69a896d41629f9b27adc99
X-GitHub-Login: n-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86138531bc5040d35d9c5822066b0a973a56a3e3)
Now it wouldn't build otherwise.
---
 pkgs/development/python-modules/tweepy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tweepy/default.nix b/pkgs/development/python-modules/tweepy/default.nix
index f837527be60c..b488ad8eaed7 100644
--- a/pkgs/development/python-modules/tweepy/default.nix
+++ b/pkgs/development/python-modules/tweepy/default.nix
@@ -8,6 +8,7 @@
 , pythonOlder
 , requests
 , requests-oauthlib
+, six
 , vcrpy
 }:
 
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     oauthlib
     requests
     requests-oauthlib
+    six
   ];
 
   checkInputs = [
