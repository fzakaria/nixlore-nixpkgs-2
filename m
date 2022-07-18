From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tinyscheme: set `mainProgram`
Date: Mon, 18 Jul 2022 21:51:49 +0000
Message-ID: <182017.patch.12257dbc8296@nixpkgs.nixlore.dev>
In-Reply-To: <182017@nixpkgs.nixlore.dev>
References: <182017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182017/commits/12257dbc8296f8f0813d8846262d4ee00dfba69a
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tinyscheme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/tinyscheme/default.nix b/pkgs/development/interpreters/tinyscheme/default.nix
index 1bdc2ef82f23..000b0534a104 100644
--- a/pkgs/development/interpreters/tinyscheme/default.nix
+++ b/pkgs/development/interpreters/tinyscheme/default.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
     homepage = "http://tinyscheme.sourceforge.net/";
     changelog = "http://tinyscheme.sourceforge.net/CHANGES";
     license = licenses.bsdOriginal;
+    mainProgram = pname;
     maintainers = [ maintainers.ebzzry ];
     platforms = platforms.unix;
   };
