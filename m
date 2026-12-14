From: "Y.Yoshihara" <yourenjiyuan220@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: add libice to the FHS environment
Date: Mon, 14 Dec 2026 00:49:31 +0000
Message-ID: <602142.patch.18b8374ccad1@nixpkgs.nixlore.dev>
In-Reply-To: <602142@nixpkgs.nixlore.dev>
References: <602142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602142/commits/18b8374ccad1a471a5c6f5dc20283c6ba8e2ac91
X-GitHub-Login: Yoshihara-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom-us/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index b442df15eea0..b8aa26ea0809 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -188,6 +188,7 @@ let
       pkgs.libatomic_ops
       pkgs.libdrm
       pkgs.libgbm
+      pkgs.libice # libdvf.so (used by aomhost to render avatars) links against libICE.so.6
       pkgs.libkrb5
       pkgs.libsm
       pkgs.libxi
