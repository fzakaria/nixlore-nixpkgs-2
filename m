From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update doc/builders/special/mkshell.section.md
Date: Sun, 02 Jan 2022 11:06:39 +0000
Message-ID: <153194.patch.ef50f0f6f09b@nixpkgs.nixlore.dev>
In-Reply-To: <153194@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194/commits/ef50f0f6f09b1f8960a921eedf08274eba54bb30
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/builders/special/mkshell.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/special/mkshell.section.md b/doc/builders/special/mkshell.section.md
index 6c8f6f0c78fe..63b94dd34747 100644
--- a/doc/builders/special/mkshell.section.md
+++ b/doc/builders/special/mkshell.section.md
@@ -24,7 +24,7 @@ pkgs.mkShell {
 
 * `name` (default: `nix-shell`). Set the name of the derivation.
 * `packages` (default: `[]`). Add build dependencies to the `nix-shell` environment.
-* `inputsFrom` (default: `[]`). Add build dependencies of the dependencies to the `nix-shell` environment.
+* `inputsFrom` (default: `[]`). Add build dependencies of the listed derivations to the `nix-shell` environment.
 * `shellHook` (default: `""`). Bash script that is executed by `nix-shell`.
 
 ... all the attributes of `stdenv.mkDerivation`.
