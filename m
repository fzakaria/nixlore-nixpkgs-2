From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] passerine: use upstream tag
Date: Mon, 29 Nov 2021 08:16:13 +0000
Message-ID: <147821.patch.7a065b79f2c4@nixpkgs.nixlore.dev>
In-Reply-To: <147821@nixpkgs.nixlore.dev>
References: <147821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147821/commits/7a065b79f2c4307cb5eb29683ea967d160847de9
X-GitHub-Login: Kozova1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/passerine/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
index 007bd50ec9e1..e5f88e586746 100644
--- a/pkgs/development/compilers/passerine/default.nix
+++ b/pkgs/development/compilers/passerine/default.nix
@@ -7,15 +7,15 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "vrtbl";
     repo = "passerine";
-    rev = "30757a528c1656c15ed3403d355d2b9dee028991";
-    sha256 = "1vffnl5472gsskq9065cifh4fk52z602sb448ghf1xq9n98drdjf";
+    rev = "v${version}";
+    hash = "sha256-TrbcULIJ9+DgQ4QsLYD5okxHoIusGJDw1PqJQwq1zu0=";
   };
 
-  cargoSha256 = "0bd8d5k6d6vwmlsbfkvxx1xbkb9wqihpnmym1lnhk875997hxsq3";
+  cargoHash = "sha256-A+sOT0rloAktDdVXe2HEPK25euh9T7c0rXybZmZpqC0=";
 
   meta = with lib; {
     description = "A small extensible programming language designed for concise expression with little code";
-    homepage = "https://github.com/vrtbl/passerine";
+    homepage = "https://www.passerine.io/";
     license = licenses.mit;
     maintainers = with maintainers; [ siraben ];
   };
