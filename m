From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: Specify supported platforms
Date: Wed, 21 Dec 2022 14:08:32 +0000
Message-ID: <207102.patch.e927cca3c1c6@nixpkgs.nixlore.dev>
In-Reply-To: <207102@nixpkgs.nixlore.dev>
References: <207102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207102/commits/e927cca3c1c64463ba7712cdcd6cb4931dc07b48
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyberchef/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
index 46e293c40ecd..c229667db474 100644
--- a/pkgs/tools/misc/cyberchef/default.nix
+++ b/pkgs/tools/misc/cyberchef/default.nix
@@ -21,5 +21,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gchq.github.io/CyberChef";
     maintainers = with maintainers; [ sebastianblunt ];
     license = licenses.asl20;
+    platforms = platforms.all;
   };
 }
