From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ucblogo: name without dash
Date: Tue, 06 Dec 2022 07:59:55 +0000
Message-ID: <204748.patch.bfe49f518315@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/bfe49f518315370b7eb026e3807d6c87f92e499a
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ucblogo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
index 84358bdb12d5..2e7f163665ba 100644
--- a/pkgs/development/interpreters/ucblogo/default.nix
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -11,7 +11,7 @@
 ,       lib
 }:
 stdenv.mkDerivation {
-  name = "ucb-logo";
+  name = "ucblogo";
   version = "6.2.2";
   src = fetchTarball {
     url = "https://github.com/jrincayc/ucblogo-code/archive/refs/tags/version_6.2.2.zip";
