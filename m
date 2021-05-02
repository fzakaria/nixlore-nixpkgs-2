From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgx-generic: init
Date: Sun, 02 May 2021 02:08:17 +0000
Message-ID: <121459.patch.f6e465937210@nixpkgs.nixlore.dev>
In-Reply-To: <121459@nixpkgs.nixlore.dev>
References: <121459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121459/commits/f6e4659372103a9500fbd72b5d287ea60b6f06e6
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b485168c6ecd..22cd571384ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29996,6 +29996,7 @@ in
   keynav = callPackage ../tools/X11/keynav { };
 
   kgx = callPackage ../applications/terminal-emulators/kgx { };
+  kgx-generic = kgx.override { genericBranding = true; };
 
   kmon = callPackage ../tools/system/kmon { };
 
