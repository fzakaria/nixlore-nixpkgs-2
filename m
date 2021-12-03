From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] jackett: 0.20.136 -> 0.20.141
Date: Fri, 03 Dec 2021 18:16:50 +0000
Message-ID: <148494.patch.00481ed65c3c@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/00481ed65c3cc2dbb6749c1aa6d2e126be67b9f9
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index fd96ed274235..b93799966f47 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.136";
+  version = "0.20.141";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "23hb1A4aH06HwzeUkRmzeKV+m2MBbPhljhaJCyFxI88=";
+    sha256 = "c6qZB8aTmhLqdpEe58bq7ycVetJCOAebZ+fhw9HvrQk=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
