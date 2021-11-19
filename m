From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keen4: Mark sourced file as unknown
Date: Fri, 19 Nov 2021 11:01:17 +0000
Message-ID: <146610.patch.38094397d704@nixpkgs.nixlore.dev>
In-Reply-To: <146610@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610/commits/38094397d704f0e5d250b305e0dca0d59b9fe132
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1091.
---
 pkgs/games/keen4/builder.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
index 3c9a1e9eb2d2..c59308429611 100644
--- a/pkgs/games/keen4/builder.sh
+++ b/pkgs/games/keen4/builder.sh
@@ -1,4 +1,5 @@
 
+# shellcheck source=/dev/null
 source "$stdenv"/setup
 
 mkdir -p "$out"/share/keen4
