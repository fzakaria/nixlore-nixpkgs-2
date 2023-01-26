From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 2.39.1 -> 2.41.0
Date: Thu, 26 Jan 2023 17:25:18 +0000
Message-ID: <212810.patch.59d055ba9719@nixpkgs.nixlore.dev>
In-Reply-To: <212810@nixpkgs.nixlore.dev>
References: <212810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212810/commits/59d055ba9719c2d69902422fd991a90e9c4bd11b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/commitizen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
index f7ba075114b7..94d1477ff105 100644
--- a/pkgs/applications/version-management/commitizen/default.nix
+++ b/pkgs/applications/version-management/commitizen/default.nix
@@ -26,13 +26,13 @@
 
 buildPythonApplication rec {
   pname = "commitizen";
-  version = "2.39.1";
+  version = "2.41.0";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-QQIYyg2zwV7cfFxGHVsLiTRBgTGs3O7OJcmURvfY3LQ=";
+    hash = "sha256-t5UPt//y3HKX/QSdgsJr8hODtFPnkqPyaMCdV5IiGWo=";
     deepClone = true;
   };
 
