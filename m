From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.slack-sdk: unmark as broken on Darwin
Date: Sat, 24 Sep 2022 17:01:47 +0000
Message-ID: <192793.patch.2cc94f363176@nixpkgs.nixlore.dev>
In-Reply-To: <192793@nixpkgs.nixlore.dev>
References: <192793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192793/commits/2cc94f36317654ecd6f6d1cfb40e7fab1128aa9d
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds now.
---
 pkgs/development/python-modules/slack-sdk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 66018d95a6e8..bf92d7d459dd 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -74,7 +74,6 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Slack Developer Kit for Python";
     homepage = "https://slack.dev/python-slack-sdk/";
     license = with licenses; [ mit ];
