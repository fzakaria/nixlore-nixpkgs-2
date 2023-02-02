From: "John Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leidenalg: doCheck is default, can be omitted
Date: Thu, 02 Feb 2023 12:00:00 +0000
Message-ID: <214166.patch.7020787db6ba@nixpkgs.nixlore.dev>
In-Reply-To: <214166@nixpkgs.nixlore.dev>
References: <214166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214166/commits/7020787db6baad29d9b88b5a82b207ebdead6f55
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/leidenalg/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/leidenalg/default.nix b/pkgs/development/python-modules/leidenalg/default.nix
index 7d8207e53143..f1b55e0ae817 100644
--- a/pkgs/development/python-modules/leidenalg/default.nix
+++ b/pkgs/development/python-modules/leidenalg/default.nix
@@ -38,8 +38,6 @@ buildPythonPackage rec {
     igraph-c
   ];
 
-  doCheck = true;
-
   checkInputs = [
     ddt
     unittestCheckHook
