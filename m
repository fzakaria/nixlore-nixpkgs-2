From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gama: add maintainer cafkafk
Date: Tue, 10 Oct 2023 06:14:06 +0000
Message-ID: <260146.patch.1510f925e095@nixpkgs.nixlore.dev>
In-Reply-To: <260146@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146/commits/1510f925e095765f861f2baaa03ef744b81b18fe
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/ga/gama/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gama/package.nix b/pkgs/by-name/ga/gama/package.nix
index 3dfc53389a71..adcb5a9d20e8 100644
--- a/pkgs/by-name/ga/gama/package.nix
+++ b/pkgs/by-name/ga/gama/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
     # changes
     license = licenses.gpl3Plus;
     mainProgram = "gama-local";
+    maintainers = with maintainers; [cafkafk];
     platforms = platforms.all;
   };
 }
