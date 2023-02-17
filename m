From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] shuriken: add to all-packages.nix
Date: Fri, 17 Feb 2023 18:08:50 +0000
Message-ID: <216837.patch.e46a2efd1c34@nixpkgs.nixlore.dev>
In-Reply-To: <216837@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837/commits/e46a2efd1c34b0c4a6a6c54c1cdde19450c1d98c
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 761941b84ea9..a10224debd6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29583,6 +29583,8 @@ with pkgs;
 
   sherlock = callPackage ../tools/security/sherlock { };
 
+  shuriken = callPackage ../applications/audio/shuriken { };
+
   rhythmbox = callPackage ../applications/audio/rhythmbox { };
 
   puddletag = libsForQt5.callPackage ../applications/audio/puddletag { };
