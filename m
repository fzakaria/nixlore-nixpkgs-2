From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] fetchdarcs: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:45 +0000
Message-ID: <146601.patch.e7f52efe77b9@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/e7f52efe77b915bf664ef6594dff47d42476cdc0
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/build-support/fetchdarcs/builder.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchdarcs/builder.sh b/pkgs/build-support/fetchdarcs/builder.sh
index 4fc993be54ff..3208208b0391 100644
--- a/pkgs/build-support/fetchdarcs/builder.sh
+++ b/pkgs/build-support/fetchdarcs/builder.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 runHook preFetch
 
 tagtext=""
