From: "nasirhm" <nasirhussainm14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave-browser: add maintainer nasirhm
Date: Tue, 01 Dec 2020 14:03:06 +0000
Message-ID: <105585.patch.63441979dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <105585@nixpkgs.nixlore.dev>
References: <105585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105585/commits/63441979dcfb32dc2f03ebb9b592600312667168
X-GitHub-Login: nasirhm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: nasirhm <nasirhussainm14@gmail.com>
---
 pkgs/applications/networking/browsers/brave/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 4987988eb3e5..d76dd8b9daa7 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
       contribute to your favorite creators automatically.
     '';
     license = licenses.mpl20;
-    maintainers = with maintainers; [ uskudnik rht jefflabonte ];
+    maintainers = with maintainers; [ uskudnik rht jefflabonte nasirhm ];
     platforms = [ "x86_64-linux" ];
   };
 }
