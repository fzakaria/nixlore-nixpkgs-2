From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nyarr: init at unstable-2023-03-03
Date: Mon, 29 May 2023 20:55:28 +0000
Message-ID: <234878.patch.f9bd3d9aba88@nixpkgs.nixlore.dev>
In-Reply-To: <234878@nixpkgs.nixlore.dev>
References: <234878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234878/commits/f9bd3d9aba8835c79402bcddd6e28eb366e6c2e2
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7daee7599b9a..7f4b45079a11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -588,6 +588,7 @@ with pkgs;
   gpick = callPackage ../tools/misc/gpick { };
 
   gridlock = callPackage ../tools/nix/gridlock { };
+  inherit (gridlock) nyarr;
 
   hwatch = callPackage ../tools/misc/hwatch { };
 
