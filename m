From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mercurial: add pacien as maintainer
Date: Sat, 08 Jan 2022 12:52:06 +0000
Message-ID: <153998.patch.a7f3bd4bf7ad@nixpkgs.nixlore.dev>
In-Reply-To: <153998@nixpkgs.nixlore.dev>
References: <153998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153998/commits/a7f3bd4bf7ad413bb4fcfe9fdb1866cc9e1fb704
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mercurial/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index c3c04da3a69a..b59bf1ff17e1 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -118,7 +118,7 @@ let
       homepage = "https://www.mercurial-scm.org";
       downloadPage = "https://www.mercurial-scm.org/release/";
       license = licenses.gpl2Plus;
-      maintainers = with maintainers; [ eelco lukegb ];
+      maintainers = with maintainers; [ eelco lukegb pacien ];
       updateWalker = true;
       platforms = platforms.unix;
     };
