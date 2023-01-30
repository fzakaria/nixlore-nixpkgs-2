From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] talon: dontWrapQtApps = true
Date: Mon, 30 Jan 2023 10:02:45 +0000
Message-ID: <213532.patch.c8f038e1e296@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/c8f038e1e2969961888b4b09cadc7316a8ca5ff7
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index 294aecdcbcbd..393a1375f077 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -184,6 +184,8 @@ stdenv.mkDerivation rec {
 
   preferLocalBuild = true;
 
+  dontWrapQtApps = true;
+
   nativeBuildInputs = [
     makeWrapper
     #autoPatchelfHook
