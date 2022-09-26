From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hatch-nodejs-version: remove duplicate dependencies
Date: Mon, 26 Sep 2022 13:34:52 +0000
Message-ID: <193032.patch.8a85537bed9f@nixpkgs.nixlore.dev>
In-Reply-To: <193032@nixpkgs.nixlore.dev>
References: <193032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193032/commits/8a85537bed9f5123531870dc0cbf55b84eae6d93
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 .../python-modules/hatch-nodejs-version/default.nix           | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-nodejs-version/default.nix b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
index 6ea42ce65fb7..77b66574078b 100644
--- a/pkgs/development/python-modules/hatch-nodejs-version/default.nix
+++ b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
@@ -20,10 +20,6 @@ buildPythonPackage rec {
     sha256 = "sha256-TBvqXjka8poQ8xxQ/H1hFYRLqnP1024uan1d9b95ags=";
   };
 
-  nativeBuildInputs = [
-    hatchling
-  ];
-
   propagatedBuildInputs = [
     hatchling
   ];
