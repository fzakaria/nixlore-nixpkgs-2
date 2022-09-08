From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xinetd: add fgaz to maintainers
Date: Thu, 08 Sep 2022 12:23:00 +0000
Message-ID: <190323.patch.9b2015979d15@nixpkgs.nixlore.dev>
In-Reply-To: <190323@nixpkgs.nixlore.dev>
References: <190323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190323/commits/9b2015979d15415327a526a20e4c43b2f0f0e5a4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xinetd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/xinetd/default.nix b/pkgs/servers/xinetd/default.nix
index e1323b084fc1..d7d1c94d9de2 100644
--- a/pkgs/servers/xinetd/default.nix
+++ b/pkgs/servers/xinetd/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     homepage = "https://github.com/openSUSE/xinetd";
     license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ fgaz ];
   };
 }
