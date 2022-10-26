From: "Korny666" <phtde@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/smartgithg/default.nix
Date: Wed, 26 Oct 2022 15:34:31 +0000
Message-ID: <197927.patch.1e8caec4164a@nixpkgs.nixlore.dev>
In-Reply-To: <197927@nixpkgs.nixlore.dev>
References: <197927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197927/commits/1e8caec4164a2c83854f0cab576c6d4f810c3301
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/version-management/smartgithg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
index 80e4bf27a580..dab74a8ec5cb 100644
--- a/pkgs/applications/version-management/smartgithg/default.nix
+++ b/pkgs/applications/version-management/smartgithg/default.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
       --prefix JAVA_HOME : ${jre} \
       --prefix SMARTGITHG_JAVA_HOME : ${jre} \
     )
- 
     # add missing shebang for start script
     sed -i $out/bin/smartgit \
       -e '1i#!/bin/bash'
