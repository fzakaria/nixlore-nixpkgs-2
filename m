From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-and-tools/hut/default.nix
Date: Thu, 03 Mar 2022 19:12:54 +0000
Message-ID: <162663.patch.09a1998f2887@nixpkgs.nixlore.dev>
In-Reply-To: <162663@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663/commits/09a1998f2887b1702a50dc395c8f3338096e3327
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/hut/default.nix             | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
index e9103f630c4a..ad0c02aa2e0d 100644
--- a/pkgs/applications/version-management/git-and-tools/hut/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hut/default.nix
@@ -39,6 +39,5 @@ buildGoModule {
     description = "A CLI tool for Sourcehut / sr.ht";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
   };
 }
