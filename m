From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] joshuto: add xrelkd to maintainers
Date: Wed, 30 Aug 2023 08:24:02 +0000
Message-ID: <252286.patch.213d719c2d55@nixpkgs.nixlore.dev>
In-Reply-To: <252286@nixpkgs.nixlore.dev>
References: <252286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252286/commits/213d719c2d55edaff7daf67cb0689971ba5e7b60
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/joshuto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/joshuto/default.nix b/pkgs/applications/file-managers/joshuto/default.nix
index e85631d1965ef..886e67f251750 100644
--- a/pkgs/applications/file-managers/joshuto/default.nix
+++ b/pkgs/applications/file-managers/joshuto/default.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kamiyaa/joshuto";
     changelog = "https://github.com/kamiyaa/joshuto/releases/tag/${src.rev}";
     license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ figsoda totoroot ];
+    maintainers = with maintainers; [ figsoda totoroot xrelkd ];
   };
 }
