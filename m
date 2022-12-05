From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.buildbot: remove whitespace
Date: Mon, 05 Dec 2022 06:31:44 +0000
Message-ID: <204595.patch.18c786729c2f@nixpkgs.nixlore.dev>
In-Reply-To: <204595@nixpkgs.nixlore.dev>
References: <204595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204595/commits/18c786729c2f90bea00fd3d7b6c0380a27fcc6ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/buildbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
index c68595dcec88..c30e54aca998 100644
--- a/pkgs/development/python-modules/buildbot/default.nix
+++ b/pkgs/development/python-modules/buildbot/default.nix
@@ -47,7 +47,7 @@ let
     nativeBuildInputs = [
       makeWrapper
     ];
- 
+
     propagatedBuildInputs = plugins ++ package.propagatedBuildInputs;
 
     installPhase = ''
