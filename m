From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] fixup
Date: Fri, 02 Sep 2022 20:01:31 +0000
Message-ID: <189504.patch.a9f6015a2c24@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/a9f6015a2c24822c5eea91b087d411441010e3c1
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 5b7fecfdd191..cb9057d937cb 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -65,11 +65,13 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+/*
   postPatch = ''
     stat src/libs/extensionsystem/pluginmanager.cpp
     cp ${./src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp} src/libs/extensionsystem/pluginmanager.cpp
     cp ${./src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp} src/plugins/welcome/welcomeplugin.cpp
   '';
+*/
 
   #buildFlags = optional withDocumentation "docs";
 
