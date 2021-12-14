From: "Josh Cooper" <josh@cooper.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: add mainProgram
Date: Tue, 14 Dec 2021 09:27:23 +0000
Message-ID: <150652.patch.768b496015b7@nixpkgs.nixlore.dev>
In-Reply-To: <150652@nixpkgs.nixlore.dev>
References: <150652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150652/commits/768b496015b73ad387b3c86a50446f82451b61b0
X-GitHub-Login: joshua-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 49f78729a310..ccbde19d2aa3 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -33,5 +33,6 @@ symlinkJoin {
     license = licenses.zlib;
     platforms = platforms.unix;
     maintainers = with maintainers; [ smironov globin TethysSvensson ];
+    mainProgram = "zathura";
   };
 }
