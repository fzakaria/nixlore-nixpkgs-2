From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3.pkgs.mistune: add pythonImportsCheck
Date: Fri, 23 Apr 2021 21:03:51 +0000
Message-ID: <120463.patch.403481caf973@nixpkgs.nixlore.dev>
In-Reply-To: <120463@nixpkgs.nixlore.dev>
References: <120463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120463/commits/403481caf97303ed3a0acc5a85983379c22049ed
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistune/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mistune/common.nix b/pkgs/development/python-modules/mistune/common.nix
index e7290ebf8227..7aba4ade4141 100644
--- a/pkgs/development/python-modules/mistune/common.nix
+++ b/pkgs/development/python-modules/mistune/common.nix
@@ -9,6 +9,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ nose ];
+  pythonImportsCheck = [ "mistune" ];
 
   meta = with lib; {
     description = "The fastest markdown parser in pure Python";
