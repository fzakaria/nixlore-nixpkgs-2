From: "wyndon" <wyndon@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-gui: add meta.mainProgram
Date: Tue, 15 Nov 2022 16:45:53 +0000
Message-ID: <201341.patch.17d7640fc6b4@nixpkgs.nixlore.dev>
In-Reply-To: <201341@nixpkgs.nixlore.dev>
References: <201341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201341/commits/17d7640fc6b4c92b4c7f6ef5bdcb1ae17c2f874a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 845038dc31a2f3cb6c6fef2ab7829ddf6bfc40d6)
---
 pkgs/applications/networking/protonvpn-gui/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
index 032d9e3d5b83..5402122a7378 100644
--- a/pkgs/applications/networking/protonvpn-gui/default.nix
+++ b/pkgs/applications/networking/protonvpn-gui/default.nix
@@ -66,6 +66,7 @@ buildPythonApplication rec {
     homepage = "https://github.com/ProtonVPN/linux-app";
     maintainers = with maintainers; [ wolfangaukang ];
     license = licenses.gpl3Plus;
+    mainProgram = "protonvpn";
     platforms = platforms.linux;
   };
 }
