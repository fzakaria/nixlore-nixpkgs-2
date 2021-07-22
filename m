From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.portalocker: remove unused inputs
Date: Thu, 22 Jul 2021 08:25:28 +0000
Message-ID: <131037.patch.f3bd064bd6f0@nixpkgs.nixlore.dev>
In-Reply-To: <131037@nixpkgs.nixlore.dev>
References: <131037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131037/commits/f3bd064bd6f021bd3362a463c3724f0ebbf81dbd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/portalocker/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
index 8b642240f9cb..eee4a1047fdd 100644
--- a/pkgs/development/python-modules/portalocker/default.nix
+++ b/pkgs/development/python-modules/portalocker/default.nix
@@ -1,7 +1,5 @@
 { lib, buildPythonPackage, fetchPypi
 , pytestCheckHook
-, pytest-cov
-, pytest-flake8
 , pytest-mypy
 , redis
 }:
