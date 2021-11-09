From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpptools: remove outdated assert
Date: Tue, 09 Nov 2021 19:55:52 +0000
Message-ID: <145240.patch.182a344607e3@nixpkgs.nixlore.dev>
In-Reply-To: <145240@nixpkgs.nixlore.dev>
References: <145240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145240/commits/182a344607e3ca8c2f26faaafeac7606d9b5c9a4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/cpptools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
index 559cb70b3879..003846fb2c43 100644
--- a/pkgs/misc/vscode-extensions/cpptools/default.nix
+++ b/pkgs/misc/vscode-extensions/cpptools/default.nix
@@ -5,8 +5,6 @@
 , gdbUseFixed ? true, gdb # The gdb default setting will be fixed to specified. Use version from `PATH` otherwise.
 }:
 
-assert gdbUseFixed -> null != gdb;
-
 /*
   Note that this version of the extension still has some nix specific issues
   which could not be fixed merely by patching (inside a C# dll).
