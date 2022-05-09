From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phonemizer: mark as broken
Date: Mon, 09 May 2022 23:54:40 +0000
Message-ID: <172258.patch.b04de95ca7d7@nixpkgs.nixlore.dev>
In-Reply-To: <172258@nixpkgs.nixlore.dev>
References: <172258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172258/commits/b04de95ca7d7edfd0e12f7aca8b6d38c11111edf
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phonemizer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
index 88bb69e9952f..c456fb94bc4c 100644
--- a/pkgs/development/python-modules/phonemizer/default.nix
+++ b/pkgs/development/python-modules/phonemizer/default.nix
@@ -66,5 +66,6 @@ buildPythonApplication rec {
     description = "Simple text to phones converter for multiple languages";
     license = licenses.gpl3;
     maintainers = with maintainers; [ ];
+    broken = true;
   };
 }
