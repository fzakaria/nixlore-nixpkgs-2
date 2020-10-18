From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing whitespace
Date: Sun, 18 Oct 2020 09:41:51 +0000
Message-ID: <100947.patch.a2c5473bd473@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947/commits/a2c5473bd473522b02e52a9135c58400c6725275
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully will satisfy auto-checks…
---
 pkgs/development/libraries/gtk/2.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 4d3a29468542..e01034a3d584 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  
+
   # passthru to prevent rebuild but allow pname and version
   passthru = { inherit pname version; };
 
