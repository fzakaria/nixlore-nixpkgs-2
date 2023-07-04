From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardinal: set mainProgram in meta
Date: Tue, 04 Jul 2023 09:22:43 +0000
Message-ID: <241448.patch.f43320fb1f1a@nixpkgs.nixlore.dev>
In-Reply-To: <241448@nixpkgs.nixlore.dev>
References: <241448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241448/commits/f43320fb1f1a44b840e4456ba572fbc0e1c91b7a
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cardinal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
index 358c1f0e7900..b8de34d6eadd 100644
--- a/pkgs/applications/audio/cardinal/default.nix
+++ b/pkgs/applications/audio/cardinal/default.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/DISTRHO/cardinal";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.magnetophon ];
+    mainProgram = "Cardinal";
     platforms = lib.platforms.all;
     # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
     broken = stdenv.isDarwin;
