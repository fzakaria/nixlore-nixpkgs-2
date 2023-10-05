From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] elm: add meta.mainProgram (matches update script)
Date: Thu, 05 Oct 2023 13:49:06 +0000
Message-ID: <259186.patch.36e507ac0e9e@nixpkgs.nixlore.dev>
In-Reply-To: <259186@nixpkgs.nixlore.dev>
References: <259186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186/commits/36e507ac0e9eb3e9c0b0e9a03c2d9347dc05645d
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
index b5d19e533f7c..a0c248af17bb 100644
--- a/pkgs/development/compilers/elm/packages/elm.nix
+++ b/pkgs/development/compilers/elm/packages/elm.nix
@@ -28,4 +28,5 @@ mkDerivation {
   homepage = "https://elm-lang.org";
   description = "The `elm` command line interface";
   license = lib.licenses.bsd3;
+  mainProgram = "elm";
 }
