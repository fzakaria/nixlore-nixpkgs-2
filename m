From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python310Packages.sshfs: update homepage
Date: Tue, 14 Mar 2023 09:21:58 +0000
Message-ID: <221138.patch.a309e2c845a6@nixpkgs.nixlore.dev>
In-Reply-To: <221138@nixpkgs.nixlore.dev>
References: <221138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221138/commits/a309e2c845a6460c426c7216e2cb1fe1e5ca8373
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 1931c3e76109..763541221d0a 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "SSH/SFTP implementation for fsspec";
-    homepage = "https://pypi.org/project/sshfs/${version}";
+    homepage = "https://github.com/fsspec/sshfs/";
     changelog = "https://github.com/fsspec/sshfs/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ melling ];
