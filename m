From: "Spencer Heywood" <l.spencer.heywood@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny: 0.10.0 -> 0.11.0
Date: Mon, 17 Jul 2023 23:12:53 +0000
Message-ID: <244070.patch.7107247ef434@nixpkgs.nixlore.dev>
In-Reply-To: <244070@nixpkgs.nixlore.dev>
References: <244070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244070/commits/7107247ef434a6840397db7964830ae8d79674b9
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/tiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
index 4d7f5b0ca36c..53245be85974 100644
--- a/pkgs/applications/networking/irc/tiny/default.nix
+++ b/pkgs/applications/networking/irc/tiny/default.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tiny";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "osa1";
     repo = pname;
     rev = "v${version}";
-    sha256 = "177d1x4z0mh0p7c5ldq70cn1j3pac50d8cil2ni50hl49c3x6yy1";
+    sha256 = "0m4kpbcfj034ki5n4f1f15gjf173c62c4nig3smmn9k03x18prm0";
   };
 
   cargoSha256 = "05q3f1wp48mwkz8n0102rwb6jzrgpx3dlbxzf3zcw8r1mblgzim1";
