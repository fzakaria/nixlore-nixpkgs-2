From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/string: drop redundant string in description of toInt.
Date: Sat, 05 Dec 2020 14:37:29 +0000
Message-ID: <105982.patch.ff1700feda84@nixpkgs.nixlore.dev>
In-Reply-To: <105982@nixpkgs.nixlore.dev>
References: <105982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105982/commits/ff1700feda845ab2a9145bd847e1d7d3d259d2b5
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describing the string argument as a string is redundant and not needed
to describe what this function does.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 6d393145eee0..5010d9159cb8 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -674,7 +674,7 @@ rec {
     else
       false;
 
-  /* Parse a string string as an int.
+  /* Parse a string as an int.
 
      Type: string -> int
 
