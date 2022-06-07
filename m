From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fahcontrol: remove autoPatchelfHook argument
Date: Tue, 07 Jun 2022 23:57:08 +0000
Message-ID: <176823.patch.070028a96044@nixpkgs.nixlore.dev>
In-Reply-To: <176823@nixpkgs.nixlore.dev>
References: <176823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176823/commits/070028a96044acab02dd080503321d3120eb02a4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is confusing as it is not used - the package .deb only contains
python (and bash)
---
 pkgs/applications/science/misc/foldingathome/control.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/misc/foldingathome/control.nix b/pkgs/applications/science/misc/foldingathome/control.nix
index e5cc02edcfbe..a64c973914c6 100644
--- a/pkgs/applications/science/misc/foldingathome/control.nix
+++ b/pkgs/applications/science/misc/foldingathome/control.nix
@@ -1,5 +1,4 @@
 { lib, stdenv
-, autoPatchelfHook
 , dpkg
 , fahviewer
 , fetchurl
