From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] TMP
Date: Fri, 27 May 2022 19:18:28 +0000
Message-ID: <174995.patch.7e84087b52a6@nixpkgs.nixlore.dev>
In-Reply-To: <174995@nixpkgs.nixlore.dev>
References: <174995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174995/commits/7e84087b52a6c23943ca7b779a26e5f72681d9e3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index cdee3b44bc75..a956350277ac 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     sha256 = "sha256-Vkau8Nk2ssdhoQOT8DhO5rXH/guz5c1xCxcTTKHZnP8=";
   };
 
-  postPatch = lib.optionalString ''
+  postPatch = ''
     #substituteInPlace tests/test_completion/test_completion.py \
     #  --replace '"/bin/bash"' '"'"$SHELL"'"'
   '';
