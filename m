From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update lib/switchs.nix
Date: Fri, 19 Feb 2021 00:22:12 +0000
Message-ID: <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661/commits/14e3a39c666729b9d7a80bf3185b66159d6cf82c
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Théo Zimmermann <theo.zimmi@gmail.com>
---
 lib/switchs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/switchs.nix b/lib/switchs.nix
index 4b372f573418..bf8643a60325 100644
--- a/lib/switchs.nix
+++ b/lib/switchs.nix
@@ -47,7 +47,7 @@ with lib; {
        ```
        where a complex-clause is either a simple-clause
        or has the form { cases = [ p1 .. pn ]; out = r; }
-       in which case the first branch such as all `pi x` are true
+       in which case the first branch such as all `pi xi` are true
 
        if the variables p are not functions,
        they are converted to a `equal p`
