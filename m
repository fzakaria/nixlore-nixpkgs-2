From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasview: remove unused input
Date: Sun, 11 Sep 2022 14:14:58 +0000
Message-ID: <190782.patch.66aaa32fc84c@nixpkgs.nixlore.dev>
In-Reply-To: <190782@nixpkgs.nixlore.dev>
References: <190782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190782/commits/66aaa32fc84c8ab7355d0ce8facc10d0de893f03
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/sasview/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
index 51dea2755785..e32a4ba0c094 100644
--- a/pkgs/applications/science/misc/sasview/default.nix
+++ b/pkgs/applications/science/misc/sasview/default.nix
@@ -1,7 +1,6 @@
 { lib
 , python3
 , fetchFromGitHub
-, which
 , wrapQtAppsHook
 }:
 
