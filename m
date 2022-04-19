From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpilight: set mainProgram = "xbacklight"
Date: Tue, 19 Apr 2022 23:14:00 +0000
Message-ID: <169372.patch.088112c89714@nixpkgs.nixlore.dev>
In-Reply-To: <169372@nixpkgs.nixlore.dev>
References: <169372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169372/commits/088112c89714e6daf490cb3877773e83c6fbdea2
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/acpilight/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/acpilight/default.nix b/pkgs/misc/acpilight/default.nix
index d6fead938a45..91bb87829131 100644
--- a/pkgs/misc/acpilight/default.nix
+++ b/pkgs/misc/acpilight/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ smakarov ];
     platforms = platforms.linux;
+    mainProgram = "xbacklight";
   };
 }
