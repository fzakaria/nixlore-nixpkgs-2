From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Include hash type in string
Date: Thu, 26 Jan 2023 21:39:45 +0000
Message-ID: <212843.patch.00be578e4a5a@nixpkgs.nixlore.dev>
In-Reply-To: <212843@nixpkgs.nixlore.dev>
References: <212843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212843/commits/00be578e4a5a9c9c57d904a23ba47d25d7eb08cd
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Colin Arnott <github@urandom.co.uk>
---
 pkgs/misc/drivers/epson-201202w/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index 7a3b1d877ad9..e9fc4a24b777 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -16,7 +16,7 @@ in
         "http://web.archive.org/web/20220212002603/http://download.ebz.epson.net/dsc/f/01/00/01/77/09/d9c270238d35e885c89b4686665b383be8308fb8/epson-inkjet-printer-201202w-1.0.0-1lsb3.2.src.rpm"
       ];
 
-      sha256 = "46adef0d526894507e622d8e8896d3ecbadffb284931d7dbc46c0662a50dcd8d";
+      hash = "sha256-Rq3vDVJolFB+Yi2OiJbT7Lrf+yhJMdfbxGwGYqUNzY0=";
     };
 
     nativeBuildInputs = [ rpmextract autoreconfHook file ];
