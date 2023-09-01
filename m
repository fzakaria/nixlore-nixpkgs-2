From: "Kai Borowiak" <quartoxuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update pkgs/development/python-modules/restinstance/default.nix
Date: Fri, 01 Sep 2023 09:00:34 +0000
Message-ID: <252734.patch.6189c232462a@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/6189c232462acdc041ee1ef196f20a1ba570bd1e
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build: normalize derivation name

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/restinstance/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index d30f522a1c006..5063733dac662 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "RESTinstance";
+  pname = "restinstance";
   version = "1.3.0";
 
   src = fetchFromGitHub {
