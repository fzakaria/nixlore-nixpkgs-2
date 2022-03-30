From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/78] acpilight: expand platforms to unix
Date: Wed, 30 Mar 2022 05:46:59 +0000
Message-ID: <166371.patch.24a1ba2d0b93@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/24a1ba2d0b93da729d80f8c99393c123185aeb37
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/acpilight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/acpilight/default.nix b/pkgs/misc/acpilight/default.nix
index d6fead938a45..381f1cdf8e3e 100644
--- a/pkgs/misc/acpilight/default.nix
+++ b/pkgs/misc/acpilight/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     description = "ACPI backlight control";
     license = licenses.gpl3;
     maintainers = with maintainers; [ smakarov ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
