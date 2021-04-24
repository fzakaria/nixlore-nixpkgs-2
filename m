From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/castty/default.nix
Date: Sat, 24 Apr 2021 00:09:31 +0000
Message-ID: <120478.patch.544475b8e5f4@nixpkgs.nixlore.dev>
In-Reply-To: <120478@nixpkgs.nixlore.dev>
References: <120478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120478/commits/544475b8e5f46cd8eb8caec10803ecf2b925a34c
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/misc/castty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/castty/default.nix b/pkgs/tools/misc/castty/default.nix
index 8c7fc064ec0e..ddda737c8b5b 100644
--- a/pkgs/tools/misc/castty/default.nix
+++ b/pkgs/tools/misc/castty/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "castty";
-  version = "2020-11-10";
+  version = "unstable-2020-11-10";
 
   src = fetchFromGitHub {
     owner = "dhobsd";
