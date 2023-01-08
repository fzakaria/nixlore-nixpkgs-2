From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cowsay: add anthonyroussel to maintainers
Date: Sun, 08 Jan 2023 21:40:03 +0000
Message-ID: <209761.patch.45650ef1a817@nixpkgs.nixlore.dev>
In-Reply-To: <209761@nixpkgs.nixlore.dev>
References: <209761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209761/commits/45650ef1a8179cdc99b5348fa911fc3f2b440ccd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cowsay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
index 165b004f17ac..87457e0a63d9 100644
--- a/pkgs/tools/misc/cowsay/default.nix
+++ b/pkgs/tools/misc/cowsay/default.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/cowsay-org/cowsay/releases/tag/v${version}";
     license = licenses.gpl3Only;
     platforms = platforms.all;
-    maintainers = with maintainers; [ rob ];
+    maintainers = with maintainers; [ rob anthonyroussel ];
   };
 }
