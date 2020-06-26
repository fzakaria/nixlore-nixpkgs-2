From: "Vo Anh Duy" <vo@anhduy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenpower: 0.1.10 -> 0.1.12
Date: Fri, 26 Jun 2020 09:10:11 +0000
Message-ID: <91574.patch.b8aad2392686@nixpkgs.nixlore.dev>
In-Reply-To: <91574@nixpkgs.nixlore.dev>
References: <91574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91574/commits/b8aad2392686842893ba7e243456361d330f6aea
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version adds support kernel 5.7
---
 pkgs/os-specific/linux/zenpower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index bc1d803bb100..43885027d9e7 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zenpower";
-  version = "0.1.10";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "ocerman";
     repo = "zenpower";
     rev = "v${version}";
-    sha256 = "1fqqaj7fq49yi2yip518036w80r9w7mkxpbkrxqzlydpma1x9v5m";
+    sha256 = "116yrw4ygh3fqwhniaqq0nps29pq87mi2q1375f1ylkfiak8n63a";
   };
 
   hardeningDisable = [ "pic" ];
