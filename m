From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 02 Jul 2021 04:37:39 +0000
Message-ID: <128938.patch.270c54df09e7@nixpkgs.nixlore.dev>
In-Reply-To: <128938@nixpkgs.nixlore.dev>
References: <128938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128938/commits/270c54df09e73390f3343734ca9c16bbfaa9db00
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editdistance-s/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/editdistance-s/default.nix b/pkgs/development/python-modules/editdistance-s/default.nix
index b3659e0710d9..8d9be707f9b4 100644
--- a/pkgs/development/python-modules/editdistance-s/default.nix
+++ b/pkgs/development/python-modules/editdistance-s/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage rec {
   pname = "editdistance-s";
   version = "1.0.0";
 
-
   src = fetchFromGitHub {
     owner = "asottile";
     repo = pname;
