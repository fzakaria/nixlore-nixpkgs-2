From: "Roni Choudhury" <roni.choudhury@kitware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add a fourth hint for `nix run`
Date: Sat, 27 Mar 2021 22:14:52 +0000
Message-ID: <117842.patch.bea6b1dadb6f@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842/commits/bea6b1dadb6f8aaa0276629c1c6e52bcf9919711
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7fa7f2305e84..298ccebdd18d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -133,6 +133,9 @@ let
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allow${allow_attr} = true; }
       to ~/.config/nixpkgs/config.nix.
+
+      d) If you are using `nix run`, in addition to one of the fixes above, you
+      may need to use the `--impure` flag as well.
     '';
 
   remediate_insecure = attrs:
