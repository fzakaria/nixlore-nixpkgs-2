From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Added derivation to package list
Date: Sat, 12 Nov 2022 21:28:50 +0000
Message-ID: <200941.patch.013343f4be70@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/013343f4be7086ba3c8d33306d01ec622f9ae7d2
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81df282bf6e6..de6eb92b9ce8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27693,6 +27693,8 @@ with pkgs;
 
   kerbrute = callPackage ../tools/security/kerbrute { };
 
+  keyoxide-web = callPackage ../servers/web-apps/keyoxide-web { };
+
   kvmtool = callPackage ../applications/virtualization/kvmtool { };
 
   exrdisplay = callPackage ../applications/graphics/exrdisplay { };
