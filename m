From: "Davide Dapelo" <dav.dap83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hash updating
Date: Wed, 12 Jul 2023 12:25:06 +0000
Message-ID: <243066.patch.c433963cf79d@nixpkgs.nixlore.dev>
In-Reply-To: <243066@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066/commits/c433963cf79dbce859e3aa815da52aef8a17360e
X-GitHub-Login: davidedapelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 792be1d465e0..a7e2c6ef4beb 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -207,7 +207,7 @@ let
       owner = "tensorflow";
       repo = "tensorflow";
       rev = "refs/tags/v${version}";
-      hash = "sha256-q59cUW6613byHk4LGl+sefO5czLSWxOrSyLbJ1pkNEY=";
+      hash = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";
     };
 
     # On update, it can be useful to steal the changes from gentoo
