From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rawdog: switch to feedparser5 for py2 compatibility
Date: Sun, 25 Oct 2020 08:50:25 +0000
Message-ID: <101635.patch.058703db4c0d@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635/commits/058703db4c0dd20af7dfcd2112bb7dcf7c576490
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/rawdog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/rawdog/default.nix b/pkgs/applications/networking/feedreaders/rawdog/default.nix
index 9fdee56b99b4..7703cbec9527 100644
--- a/pkgs/applications/networking/feedreaders/rawdog/default.nix
+++ b/pkgs/applications/networking/feedreaders/rawdog/default.nix
@@ -9,7 +9,7 @@ python2Packages.buildPythonApplication rec {
     sha256 = "18nyg19mwxyqdnykplkqmzb4n27vvrhvp639zai8f81gg9vdbsjp";
   };
 
-  propagatedBuildInputs = with python2Packages; [ feedparser ];
+  propagatedBuildInputs = with python2Packages; [ feedparser5 ];
 
   namePrefix = "";
 
