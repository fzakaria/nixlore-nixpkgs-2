From: "Curtis John" <crutonjohn@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update pkgs/applications/networking/cluster/kns/default.nix
Date: Sat, 01 Oct 2022 22:48:09 +0000
Message-ID: <193995.patch.013daa15349a@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/013daa15349a01cec31e9159dbcd61e1ff4e4654
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Mendez <708570+mmlb@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/kns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 6bfafdb69711..56479e4bb0a4 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, fetchFromGitHub, bash }:
+{ stdenvNoCC, lib, fetchFromGitHub, fzf, kubectl }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "kns";
