From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/flynt/default.nix
Date: Thu, 09 Sep 2021 12:39:28 +0000
Message-ID: <137177.patch.8bfa27431b99@nixpkgs.nixlore.dev>
In-Reply-To: <137177@nixpkgs.nixlore.dev>
References: <137177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137177/commits/8bfa27431b9938a3425760295fe3ae4690d64184
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/flynt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flynt/default.nix b/pkgs/development/python-modules/flynt/default.nix
index 7e15a7d304d2..836572b2b41c 100644
--- a/pkgs/development/python-modules/flynt/default.nix
+++ b/pkgs/development/python-modules/flynt/default.nix
@@ -5,6 +5,7 @@
 , astor
 , pytestCheckHook
 }:
+
 buildPythonPackage rec {
   pname = "flynt";
   version = "0.66";
