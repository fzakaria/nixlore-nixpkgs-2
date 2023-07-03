From: "justinlime1999" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] remove maintainers
Date: Mon, 03 Jul 2023 19:25:04 +0000
Message-ID: <241334.patch.8d1d37c56a9a@nixpkgs.nixlore.dev>
In-Reply-To: <241334@nixpkgs.nixlore.dev>
References: <241334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241334/commits/8d1d37c56a9a15be1bf2111ba78e526a5bbdf8a2
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/maxfetch/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/maxfetch/default.nix b/pkgs/tools/misc/maxfetch/default.nix
index 4fd564a4d3af..42e7b2ac61d9 100644
--- a/pkgs/tools/misc/maxfetch/default.nix
+++ b/pkgs/tools/misc/maxfetch/default.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation {
     description = "A fetching program written in shell";
     homepage = "https://github.com/jobcmax/maxfetch";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ justinlime jobcmax ];
     platforms = platforms.linux;
   };
 }
