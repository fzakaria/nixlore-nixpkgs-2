From: "Mika Naylor" <mail@autophagy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] black: add autophagy as maintainer
Date: Mon, 25 Oct 2021 10:29:41 +0000
Message-ID: <142844.patch.40cc369f7560@nixpkgs.nixlore.dev>
In-Reply-To: <142844@nixpkgs.nixlore.dev>
References: <142844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142844/commits/40cc369f756018a05b8c251825f2d7294b59ec8e
X-GitHub-Login: autophagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index ece5707ae676..eef639fad1c6 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -80,6 +80,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/psf/black";
     changelog = "https://github.com/psf/black/blob/${version}/CHANGES.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ sveitser ];
+    maintainers = with maintainers; [ sveitser autophagy ];
   };
 }
