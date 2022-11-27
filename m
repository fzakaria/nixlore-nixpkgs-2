From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: fixup evaluation without allowed aliases
Date: Sun, 27 Nov 2022 09:39:58 +0000
Message-ID: <203213.patch.94d6c732d1d1@nixpkgs.nixlore.dev>
In-Reply-To: <203213@nixpkgs.nixlore.dev>
References: <203213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203213/commits/94d6c732d1d11df8916ef17406ae0827d29e94fa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a regression from PR #172736
---
 pkgs/build-support/docker/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 9a0d01acaae8..c6ab4589aefa 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -19,7 +19,6 @@
 , pigz
 , rsync
 , runCommand
-, runCommandNoCC
 , runtimeShell
 , shadow
 , skopeo
