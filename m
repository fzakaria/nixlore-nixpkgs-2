From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 2.2.6 -> 2.2.7
Date: Wed, 27 Oct 2021 14:39:17 +0000
Message-ID: <143172.patch.baef45bc304c@nixpkgs.nixlore.dev>
In-Reply-To: <143172@nixpkgs.nixlore.dev>
References: <143172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143172/commits/baef45bc304c81009a6864830350b0b044492b0b
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quickemu: 2.2.6 -> 2.2.7

quickemu: 2.2.6 -> 2.2.7
---
 pkgs/development/quickemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index fc3a09b4c7df..f7807a9d1c9a 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -40,13 +40,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "2.2.6";
+  version = "2.2.7";
 
   src = fetchFromGitHub {
     owner = "wimpysworld";
     repo = pname;
     rev = version;
-    sha256 = "sha256-gextBOWxJafwdWzkp89thhRgcy1XBTDh2VyseHQM1G0=";
+    sha256 = "sha256-TNG1pCePsi12QQafhayhj+V5EXq+v7qmaW5v5X8ER6s=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
