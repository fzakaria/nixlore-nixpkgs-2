From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/sphinx-better-theme/default.nix
Date: Thu, 05 May 2022 00:31:05 +0000
Message-ID: <171595.patch.3636e3fabe5f@nixpkgs.nixlore.dev>
In-Reply-To: <171595@nixpkgs.nixlore.dev>
References: <171595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171595/commits/3636e3fabe5f5b9a91dded0c9f9873b49f6c04af
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../development/python-modules/sphinx-better-theme/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-better-theme/default.nix b/pkgs/development/python-modules/sphinx-better-theme/default.nix
index b71e0422a2e1..8227eca47d84 100644
--- a/pkgs/development/python-modules/sphinx-better-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-better-theme/default.nix
@@ -11,8 +11,9 @@ buildPythonPackage rec {
     rev = "v${version}";
     sha256 = "07lhfmsjcfzcchsjzh6kxdq5s47j2a6lb5wv3m1kmv2hcm3gvddh";
   };
-  propagatedBuildInputs = [ ];
+
   nativeBuildInputs = [ sphinxHook ];
+
   pythonImportsCheck = [ "better" ];
 
   meta = with lib; {
