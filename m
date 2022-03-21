From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pint-pandas/default.nix
Date: Mon, 21 Mar 2022 17:33:58 +0000
Message-ID: <165138.patch.7eaa1c88e970@nixpkgs.nixlore.dev>
In-Reply-To: <165138@nixpkgs.nixlore.dev>
References: <165138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165138/commits/7eaa1c88e970925310e100b0f4ed7ef22eee8218
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pint-pandas/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pint-pandas/default.nix b/pkgs/development/python-modules/pint-pandas/default.nix
index e5c0a2f6b7cf..385c4c13bd6d 100644
--- a/pkgs/development/python-modules/pint-pandas/default.nix
+++ b/pkgs/development/python-modules/pint-pandas/default.nix
@@ -45,5 +45,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/hgrecco/pint-pandas";
     maintainers = with maintainers; [ doronbehar ];
   };
-
 }
