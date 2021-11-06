From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/servers/gpm/default.nix
Date: Sat, 06 Nov 2021 17:09:29 +0000
Message-ID: <144909.patch.40a00140fccd@nixpkgs.nixlore.dev>
In-Reply-To: <144909@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909/commits/40a00140fccd65182a335f301f28a4f35b272b7e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/gpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index 023719010b7e..139abee5494b 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -5,8 +5,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "gpm-unstable";
-  version = "2020-06-17";
+  pname = "gpm";
+  version = "unstable-2020-06-17";
 
   src = fetchFromGitHub {
     owner = "telmich";
