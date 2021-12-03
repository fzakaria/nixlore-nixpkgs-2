From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] jackett: 0.20.123 -> 0.20.136
Date: Fri, 03 Dec 2021 18:16:49 +0000
Message-ID: <148494.patch.663e74298e71@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/663e74298e71086a0c7960f57aff05dcbc76c61c
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index f7dd1c927f8a..fd96ed274235 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.123";
+  version = "0.20.136";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "H4DQOEjRw0Sbcy1+xytRkb8cXZu2azZUd5zBSG1EzjE=";
+    sha256 = "23hb1A4aH06HwzeUkRmzeKV+m2MBbPhljhaJCyFxI88=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
