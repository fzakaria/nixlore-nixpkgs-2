From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/filesystems/lfs/default.nix
Date: Sun, 10 Oct 2021 11:37:56 +0000
Message-ID: <141178.patch.e094fbf2960b@nixpkgs.nixlore.dev>
In-Reply-To: <141178@nixpkgs.nixlore.dev>
References: <141178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141178/commits/e094fbf2960b52afb69ffdc504ab96a9bfa73d3f
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Gräfenstein <git@samuelgrf.com>
---
 pkgs/tools/filesystems/lfs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
index bd986ff58e74..d1988183bf19 100644
--- a/pkgs/tools/filesystems/lfs/default.nix
+++ b/pkgs/tools/filesystems/lfs/default.nix
@@ -1,6 +1,4 @@
 { lib
-, stdenv
-, pkgs
 , fetchFromGitHub
 , rustPlatform
 }:
