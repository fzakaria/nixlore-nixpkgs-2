From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/ansible-doctor/default.nix
Date: Tue, 22 Mar 2022 15:10:10 +0000
Message-ID: <165289.patch.1bb89f16be8d@nixpkgs.nixlore.dev>
In-Reply-To: <165289@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289/commits/1bb89f16be8debe549c1a9863dc8050734b288b3
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-doctor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
index 57cde3d7d146..09ed4cb5ed28 100644
--- a/pkgs/development/python-modules/ansible-doctor/default.nix
+++ b/pkgs/development/python-modules/ansible-doctor/default.nix
@@ -3,6 +3,7 @@
 , lib
 
 # pythonPackages
+, anyconfig
 , appdirs
 , colorama
 , environs
