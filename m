From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Wed, 30 Jun 2021 05:08:28 +0000
Message-ID: <128730.patch.a31fe49b96b1@nixpkgs.nixlore.dev>
In-Reply-To: <128730@nixpkgs.nixlore.dev>
References: <128730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128730/commits/a31fe49b96b10e59a4bfd76f67a18ed7a0f3ad97
X-GitHub-Login: happysalada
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
