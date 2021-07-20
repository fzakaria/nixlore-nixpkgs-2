From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ossec: remove phases
Date: Tue, 20 Jul 2021 10:33:50 +0000
Message-ID: <130753.patch.67d0658e6530@nixpkgs.nixlore.dev>
In-Reply-To: <130753@nixpkgs.nixlore.dev>
References: <130753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130753/commits/67d0658e65303704fc231f0055c8c0a9a8e4ad5c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ossec/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/ossec/default.nix b/pkgs/tools/security/ossec/default.nix
index 22374e1d302b..89c71d8ffc7e 100644
--- a/pkgs/tools/security/ossec/default.nix
+++ b/pkgs/tools/security/ossec/default.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ which ];
 
-  phases = [ "unpackPhase" "patchPhase" "buildPhase" ];
-
   patches = [ ./no-root.patch ];
 
   buildPhase = ''
