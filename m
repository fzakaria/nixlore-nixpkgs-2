From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zls: set platforms
Date: Sat, 16 Jul 2022 22:17:35 +0000
Message-ID: <181770.patch.a1b4b3960f3a@nixpkgs.nixlore.dev>
In-Reply-To: <181770@nixpkgs.nixlore.dev>
References: <181770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181770/commits/a1b4b3960f3a0b0685d25c7a03f24fd4da466400
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zls/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index a48dbf9e30f9..8cb041b90b2e 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/zigtools/zls";
     license = licenses.mit;
     maintainers = with maintainers; [ fortuneteller2k ];
+    platforms = platforms.unix;
   };
 }
