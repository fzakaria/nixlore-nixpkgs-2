From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/security/gopass/git-credential.nix
Date: Fri, 26 Feb 2021 11:36:23 +0000
Message-ID: <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
In-Reply-To: <114457@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457/commits/2700fd73aa495dad63a489f115b5f0f8eab66a8c
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/git-credential.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
index 00bc65fb1b4e..e4c1d8c9ac72 100644
--- a/pkgs/tools/security/gopass/git-credential.nix
+++ b/pkgs/tools/security/gopass/git-credential.nix
@@ -2,7 +2,6 @@
 , makeWrapper
 , buildGoModule
 , fetchFromGitHub
-, installShellFiles
 , gopass
 }:
 
