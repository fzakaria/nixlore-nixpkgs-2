From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.ssh-mitm: update license
Date: Sun, 25 Dec 2022 14:29:32 +0000
Message-ID: <207694.patch.69562a33ed15@nixpkgs.nixlore.dev>
In-Reply-To: <207694@nixpkgs.nixlore.dev>
References: <207694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207694/commits/69562a33ed159ce2985233f6e93d90394d7432b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssh-mitm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ssh-mitm/default.nix b/pkgs/development/python-modules/ssh-mitm/default.nix
index 16298c97e408..1834ade0cc71 100644
--- a/pkgs/development/python-modules/ssh-mitm/default.nix
+++ b/pkgs/development/python-modules/ssh-mitm/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     description = "Tool for SSH security audits";
     homepage = "https://github.com/ssh-mitm/ssh-mitm";
     changelog = "https://github.com/ssh-mitm/ssh-mitm/blob/${version}/CHANGELOG.md";
-    license = licenses.lgpl3Only;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
