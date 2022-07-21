From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/servers/unfs3/default.nix
Date: Thu, 21 Jul 2022 07:58:44 +0000
Message-ID: <182309.patch.6ec6e4fa3b0f@nixpkgs.nixlore.dev>
In-Reply-To: <182309@nixpkgs.nixlore.dev>
References: <182309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309/commits/6ec6e4fa3b0f98c3910f2d7b044198618fdfc1e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/servers/unfs3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
index 5417a14985ea..0282288062e7 100644
--- a/pkgs/servers/unfs3/default.nix
+++ b/pkgs/servers/unfs3/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "unfs3";
     repo = pname;
-    rev = "c8f2d2cd4529955419bad0e163f88d47ff176b8d";
-    sha256 = "sha256-5iAriIutBhwyZVS7AG2fnkrHOI7pNAKfYv062Cy0WXw=";
+    rev = "refs/tags/unfs-${version}";
+    hash = "";
   };
 
   nativeBuildInputs = [ flex bison autoreconfHook pkg-config ];
