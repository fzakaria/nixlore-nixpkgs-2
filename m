From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keen4: Add shebang line
Date: Fri, 19 Nov 2021 11:01:18 +0000
Message-ID: <146610.patch.8737cb2cc4a9@nixpkgs.nixlore.dev>
In-Reply-To: <146610@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610/commits/8737cb2cc4a9a36ebdfe899f04a83f084dcf3a4c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/games/keen4/builder.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
index c59308429611..571cd5a9c4bc 100644
--- a/pkgs/games/keen4/builder.sh
+++ b/pkgs/games/keen4/builder.sh
@@ -1,3 +1,4 @@
+#!/usr/bin/env bash
 
 # shellcheck source=/dev/null
 source "$stdenv"/setup
