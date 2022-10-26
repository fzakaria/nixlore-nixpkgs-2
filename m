From: "Ali Abdel-Qader" <abdelqaderali@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-fhs: add lttng-ust to FHS env
Date: Wed, 26 Oct 2022 15:56:11 +0000
Message-ID: <197932.patch.e51b3e39d7ae@nixpkgs.nixlore.dev>
In-Reply-To: <197932@nixpkgs.nixlore.dev>
References: <197932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197932/commits/e51b3e39d7ae666b66c25e3558f1b43b2d6a3a23
X-GitHub-Login: thrifty-txt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Microsoft CSharp extension requires this library for the Razor
language server to run without patching.
---
 pkgs/applications/editors/vscode/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 59910c89428b..1d7d2daaf4c6 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -162,6 +162,7 @@ let
       icu
       libunwind
       libuuid
+      lttng-ust
       openssl
       zlib
 
