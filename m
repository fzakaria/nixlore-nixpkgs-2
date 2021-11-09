From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antennas: fix version number
Date: Tue, 09 Nov 2021 19:14:10 +0000
Message-ID: <145234.patch.6296b557a649@nixpkgs.nixlore.dev>
In-Reply-To: <145234@nixpkgs.nixlore.dev>
References: <145234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145234/commits/6296b557a649c227fcf2573ac48ec0356750dcc2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/antennas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/antennas/default.nix b/pkgs/servers/antennas/default.nix
index 551cf593b2de..ae0e22e0f21c 100644
--- a/pkgs/servers/antennas/default.nix
+++ b/pkgs/servers/antennas/default.nix
@@ -2,7 +2,7 @@
 
 mkYarnPackage rec {
   pname = "antennas";
-  version = "3.1+git5e1f7375";
+  version = "unstable-2021-01-21";
 
   src = fetchFromGitHub {
     owner = "TheJF";
