From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] semgrep: Relax attrs version requirement
Date: Tue, 13 Sep 2022 01:24:30 +0000
Message-ID: <190999.patch.e25cd2f13c97@nixpkgs.nixlore.dev>
In-Reply-To: <190999@nixpkgs.nixlore.dev>
References: <190999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190999/commits/e25cd2f13c978749bfe076aa209e5b182aae7d1d
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets semgrep building again.
---
 pkgs/tools/security/semgrep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
index 01234c519823..1df7c515e305 100644
--- a/pkgs/tools/security/semgrep/default.nix
+++ b/pkgs/tools/security/semgrep/default.nix
@@ -22,6 +22,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRelaxDeps = [
+    "attrs"
     "boltons"
     "jsonschema"
     "typing-extensions"
