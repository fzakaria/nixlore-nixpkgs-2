From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python310Packages.bandit: add changelog to meta
Date: Tue, 06 Dec 2022 20:30:11 +0000
Message-ID: <204850.patch.ce5ee4b2bbaa@nixpkgs.nixlore.dev>
In-Reply-To: <204850@nixpkgs.nixlore.dev>
References: <204850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204850/commits/ce5ee4b2bbaa89d171a221148886ca46e16cca51
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bandit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
index 51d6ed342659..73de9a4688d0 100644
--- a/pkgs/development/python-modules/bandit/default.nix
+++ b/pkgs/development/python-modules/bandit/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Security oriented static analyser for python code";
     homepage = "https://bandit.readthedocs.io/";
+    changelog = "https://github.com/PyCQA/bandit/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ kamadorueda ];
   };
