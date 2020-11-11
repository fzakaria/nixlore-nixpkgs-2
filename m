From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde2-decoration: 1.0 -> 1.1
Date: Wed, 11 Nov 2020 11:17:27 +0000
Message-ID: <103432.patch.f9badda67dcd@nixpkgs.nixlore.dev>
In-Reply-To: <103432@nixpkgs.nixlore.dev>
References: <103432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103432/commits/f9badda67dcde62c4855bb6d433241f9f7fc85a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/kde2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/kde2/default.nix b/pkgs/data/themes/kde2/default.nix
index 547e4f30aa6c..f3be976d4ae6 100644
--- a/pkgs/data/themes/kde2/default.nix
+++ b/pkgs/data/themes/kde2/default.nix
@@ -5,13 +5,13 @@
 
 mkDerivation rec {
   pname = "kde2-decoration";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "repos-holder";
     repo = "kdecoration2-kde2";
     rev = version;
-    sha256 = "1766z9wscybcqvr828xih93b3rab3hb0ghsf818iflhp1xy0js08";
+    sha256 = "1iyvk02sa6vdqxgsjj6mz7c7qmhz8jlblqadxrf14lc4gs7vasnb";
   };
 
   enableParallelBuilding = true;
