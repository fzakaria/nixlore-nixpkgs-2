From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopsuinfo: mark package as Linux-only
Date: Wed, 10 Aug 2022 12:09:30 +0000
Message-ID: <185898.patch.3f9a94502571@nixpkgs.nixlore.dev>
In-Reply-To: <185898@nixpkgs.nixlore.dev>
References: <185898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185898/commits/3f9a94502571257b56b761bd5be6d68897f34fb0
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gopsuinfo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/gopsuinfo/default.nix b/pkgs/tools/system/gopsuinfo/default.nix
index 2499b85ae042..47d9500bf600 100644
--- a/pkgs/tools/system/gopsuinfo/default.nix
+++ b/pkgs/tools/system/gopsuinfo/default.nix
@@ -36,5 +36,6 @@ buildGoModule rec {
     homepage = "https://github.com/nwg-piotr/gopsuinfo";
     license = licenses.bsd2;
     maintainers = with maintainers; [ otini ];
+    platforms = platforms.linux;
   };
 }
