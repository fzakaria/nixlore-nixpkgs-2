From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chore(python3Packages.installer): fix spelling of maintainer
Date: Mon, 17 Jan 2022 14:38:39 +0000
Message-ID: <155377.patch.9d35e94b0d9c@nixpkgs.nixlore.dev>
In-Reply-To: <155377@nixpkgs.nixlore.dev>
References: <155377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155377/commits/9d35e94b0d9c6a7df27e0cbf81834b9924fa30ef
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/installer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index fe2b10b67dfb..a19f27a0a753 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pradyunsg/installer";
     description = "A low-level library for installing a Python package from a wheel distribution.";
     license = licenses.mit;
-    maintainers = with maintainers; [ cpcloud FRidh ];
+    maintainers = with maintainers; [ cpcloud fridh ];
   };
 }
