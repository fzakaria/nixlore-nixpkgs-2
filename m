From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] xorg: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:28 +0000
Message-ID: <146601.patch.11649e58d4a4@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/11649e58d4a4f529af633fe1efe85cb9b6d5be8e
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/im/imake/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imake/setup-hook.sh b/pkgs/by-name/im/imake/setup-hook.sh
index 351ffab34d0f..1706f5c19d19 100644
--- a/pkgs/by-name/im/imake/setup-hook.sh
+++ b/pkgs/by-name/im/imake/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 export IMAKECPP="@tradcpp@/bin/tradcpp"
 
 imakeConfigurePhase() {
