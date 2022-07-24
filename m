From: "meowmeowcat" <meowmeowcat1211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update default.nix
Date: Sun, 24 Jul 2022 11:30:34 +0000
Message-ID: <182688.patch.f4f34252aa3b@nixpkgs.nixlore.dev>
In-Reply-To: <182688@nixpkgs.nixlore.dev>
References: <182688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182688/commits/f4f34252aa3b83865af5a96899ca0399b43adb44
X-GitHub-Login: dukecat0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index d7cf476f3bd9..8e80afbafc33 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage rec {
   pname = "pipx";
   version = "1.1.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
