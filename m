From: "Paul Hendry" <paul@ijj.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncthing: remove pshendry from maintainers
Date: Sun, 28 Mar 2021 21:27:34 +0000
Message-ID: <117911.patch.50557c226e6a@nixpkgs.nixlore.dev>
In-Reply-To: <117911@nixpkgs.nixlore.dev>
References: <117911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117911/commits/50557c226e6aed850657a040355a8485f7ff4bb6
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 97ce75dfc9ce..6d4b3fe34c42 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -47,7 +47,7 @@ let
         description = "Open Source Continuous File Synchronization";
         changelog = "https://github.com/syncthing/syncthing/releases/tag/v${version}";
         license = licenses.mpl20;
-        maintainers = with maintainers; [ pshendry joko peterhoeg andrew-d ];
+        maintainers = with maintainers; [ joko peterhoeg andrew-d ];
         platforms = platforms.unix;
       };
     };
