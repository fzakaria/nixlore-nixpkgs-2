From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] toot: Switch to pname attribute
Date: Tue, 12 Oct 2021 09:38:08 +0000
Message-ID: <141354.patch.cba0c280ca19@nixpkgs.nixlore.dev>
In-Reply-To: <141354@nixpkgs.nixlore.dev>
References: <141354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141354/commits/cba0c280ca19c9bd142527649866f55e5efb4f5c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/toot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 3a4c26d3872e..81cb0e002c06 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -1,8 +1,8 @@
 { lib, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
+  pname   = "toot";
   version = "0.28.0";
-  name    = "toot-${version}";
 
   src = fetchFromGitHub {
     owner  = "ihabunek";
