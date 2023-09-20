From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] nix-required-mounts: link the issue about unavailable .drvs
Date: Wed, 20 Sep 2023 04:16:30 +0000
Message-ID: <256230.patch.3a0d77748619@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/3a0d777486191cbdd2ffc7e31f25156da94c4831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-required-mounts/main.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
index 8e32483e8a4b..1d263dcd1028 100644
--- a/pkgs/by-name/ni/nix-required-mounts/main.py
+++ b/pkgs/by-name/ni/nix-required-mounts/main.py
@@ -64,7 +64,7 @@ def entrypoint():
     if not Path(drv_path).exists():
         print(
             f"[E] {drv_path} doesn't exist."
-            " This may happen with the remote builds."
+            " Cf. https://github.com/NixOS/nix/issues/9272"
             " Exiting the hook",
             file=stderr,
         )
