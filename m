From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sumneko-lua-language-server: set meta.mainProgram
Date: Sun, 26 Sep 2021 23:57:27 +0000
Message-ID: <139580.patch.f339e9af4205@nixpkgs.nixlore.dev>
In-Reply-To: <139580@nixpkgs.nixlore.dev>
References: <139580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139580/commits/f339e9af4205498f7e003beb799d21dad5a43b33
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sumneko-lua-language-server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
index 9b0bba533f5f..1f2553e32f37 100644
--- a/pkgs/development/tools/sumneko-lua-language-server/default.nix
+++ b/pkgs/development/tools/sumneko-lua-language-server/default.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ mjlbach ];
     platforms = platforms.linux;
+    mainProgram = "lua-language-server";
   };
 }
