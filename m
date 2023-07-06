From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] welle-io: add mainProgram to meta
Date: Thu, 06 Jul 2023 18:56:34 +0000
Message-ID: <241963.patch.aa5e271b8646@nixpkgs.nixlore.dev>
In-Reply-To: <241963@nixpkgs.nixlore.dev>
References: <241963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241963/commits/aa5e271b86469ba793137cbbe25bf4dd3741029a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/welle-io/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/welle-io/default.nix b/pkgs/applications/radio/welle-io/default.nix
index fcb35bd66a49..db5cae7a96e2 100644
--- a/pkgs/applications/radio/welle-io/default.nix
+++ b/pkgs/applications/radio/welle-io/default.nix
@@ -42,5 +42,6 @@ mkDerivation rec {
     maintainers = with maintainers; [ ck3d markuskowa ];
     license = licenses.gpl2Only;
     platforms = [ "x86_64-linux" "i686-linux" ] ++ platforms.darwin;
+    mainProgram = "welle-io";
   };
 }
