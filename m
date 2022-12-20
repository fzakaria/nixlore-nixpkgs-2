From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackgen-nf-font: 2.7.1 -> 2.8.0
Date: Tue, 20 Dec 2022 00:56:46 +0000
Message-ID: <206952.patch.4b0671d66abf@nixpkgs.nixlore.dev>
In-Reply-To: <206952@nixpkgs.nixlore.dev>
References: <206952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206952/commits/4b0671d66abf8b222d6552f6a328c3e80a42764f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hackgen/nerdfont.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/hackgen/nerdfont.nix b/pkgs/data/fonts/hackgen/nerdfont.nix
index effa2bc45ad4..f563a2eb479b 100644
--- a/pkgs/data/fonts/hackgen/nerdfont.nix
+++ b/pkgs/data/fonts/hackgen/nerdfont.nix
@@ -4,10 +4,10 @@
 
 fetchzip rec {
   pname = "hackgen-nf-font";
-  version = "2.7.1";
+  version = "2.8.0";
 
   url = "https://github.com/yuru7/HackGen/releases/download/v${version}/HackGen_NF_v${version}.zip";
-  sha256 = "sha256-9sylGr37kKIGWgThZFqL2y6oI3t2z4kbXYk5DBMIb/g=";
+  sha256 = "sha256-xRFedeavEJY9OZg+gePF5ImpLTYdbSba5Wr9k0ivpkE=";
   postFetch = ''
     install -Dm644 $out/*.ttf -t $out/share/fonts/hackgen-nf
     shopt -s extglob dotglob
