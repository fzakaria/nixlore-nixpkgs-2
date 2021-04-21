From: "JordiPlayGames" <82941543+JordiPlayGames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add apt to all-packages.nix.
Date: Wed, 21 Apr 2021 10:15:09 +0000
Message-ID: <120044.patch.d786f0d17151@nixpkgs.nixlore.dev>
In-Reply-To: <120044@nixpkgs.nixlore.dev>
References: <120044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120044/commits/d786f0d171516c284f208b251bde18d537b4adc6
X-GitHub-Login: JordiPlayGames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ad15c084ab2..54ab158a9111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -758,6 +758,8 @@ in
   agda-pkg = callPackage ../development/tools/agda-pkg { };
 
   agi = callPackage ../tools/graphics/agi { };
+  
+  apt = callPackage ../tools/package-management/apt { };
 
   agrep = callPackage ../tools/text/agrep { };
 
