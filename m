From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waypaper: add meta.mainProgram
Date: Mon, 11 Sep 2023 20:48:27 +0000
Message-ID: <254626.patch.b5917d947391@nixpkgs.nixlore.dev>
In-Reply-To: <254626@nixpkgs.nixlore.dev>
References: <254626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254626/commits/b5917d947391fd909930c75d94d3386eb5318d6a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waypaper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
index cfb7ec3abf69..443c98053d6a 100644
--- a/pkgs/applications/misc/waypaper/default.nix
+++ b/pkgs/applications/misc/waypaper/default.nix
@@ -45,6 +45,7 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://github.com/anufrievroman/waypaper";
     license = licenses.gpl3Only;
+    mainProgram = "waypaper";
     maintainers = with maintainers; [ totalchaos ];
     platforms = platforms.linux;
   };
