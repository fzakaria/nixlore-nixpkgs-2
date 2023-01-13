From: "Dave Aitken" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcpflow: broaden platforms to unix
Date: Fri, 13 Jan 2023 10:55:30 +0000
Message-ID: <210513.patch.f59b2fbc630f@nixpkgs.nixlore.dev>
In-Reply-To: <210513@nixpkgs.nixlore.dev>
References: <210513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210513/commits/f59b2fbc630f6c3c930ab3b963858c368b56bf08
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/tools/networking/tcpflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpflow/default.nix b/pkgs/tools/networking/tcpflow/default.nix
index bf483959331c..46fda2295943 100644
--- a/pkgs/tools/networking/tcpflow/default.nix
+++ b/pkgs/tools/networking/tcpflow/default.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license     = licenses.gpl3;
     maintainers = with maintainers; [ raskin obadz ];
-    platforms   = platforms.linux ++ [ "aarch64-darwin" ];
+    platforms   = platforms.unix;
   };
 }
