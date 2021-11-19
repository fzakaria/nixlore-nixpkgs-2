From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] undmg: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:33 +0000
Message-ID: <146601.patch.20e85df65aac@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/20e85df65aacd6fa247686e0a56b8832c0ea71ae
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/un/undmg/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/undmg/setup-hook.sh b/pkgs/by-name/un/undmg/setup-hook.sh
index bc7ed76107ef..1e2382bafb1b 100644
--- a/pkgs/by-name/un/undmg/setup-hook.sh
+++ b/pkgs/by-name/un/undmg/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 unpackCmdHooks+=(_tryUnpackDmg)
 _tryUnpackDmg() {
     if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
