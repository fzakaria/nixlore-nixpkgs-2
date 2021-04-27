From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: sets main program
Date: Tue, 27 Apr 2021 11:46:03 +0000
Message-ID: <120852.patch.2dc6743ba7d0@nixpkgs.nixlore.dev>
In-Reply-To: <120852@nixpkgs.nixlore.dev>
References: <120852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120852/commits/2dc6743ba7d00829353d4bcc07f429f7a7281396
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index ee291ccdc03c..98a73e1acd38 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ Br1ght0ne johntitor marsam ];
     platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
+    mainProgram = "nu";
   };
 
   passthru = {
