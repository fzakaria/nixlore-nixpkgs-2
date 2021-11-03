From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 2.2.7 -> 2.3.0
Date: Wed, 03 Nov 2021 22:56:07 +0000
Message-ID: <144557.patch.42399274f19b@nixpkgs.nixlore.dev>
In-Reply-To: <144557@nixpkgs.nixlore.dev>
References: <144557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144557/commits/42399274f19b708d562301f5163e90a63f4cbc4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index f7807a9d1c9a..f3f9f336520e 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -40,13 +40,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "2.2.7";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "wimpysworld";
     repo = pname;
     rev = version;
-    sha256 = "sha256-TNG1pCePsi12QQafhayhj+V5EXq+v7qmaW5v5X8ER6s=";
+    sha256 = "sha256-q5hwxCkL15HcEXTlUYbSn909NBnnx5VE/9PcTMuaEo4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
