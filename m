From: "Roni Choudhury" <roni.choudhury@kitware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Make explanation more comprehensive
Date: Sat, 27 Mar 2021 22:14:53 +0000
Message-ID: <117842.patch.ade15a553c51@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842/commits/ade15a553c51bf20eba81951f1ef3cdc48541822
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 298ccebdd18d..0c234d87e220 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -134,7 +134,8 @@ let
         { allow${allow_attr} = true; }
       to ~/.config/nixpkgs/config.nix.
 
-      d) If you are using `nix run`, in addition to one of the fixes above, you
+      d) If you are using the unstable `nix` commands (e.g., `nix run`, `nix
+      build`, `nix shell`, etc.), in addition to one of the fixes above, you
       may need to use the `--impure` flag as well.
     '';
 
