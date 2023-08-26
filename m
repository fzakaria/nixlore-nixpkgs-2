From: "laura" <laurailway@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 06:09:02 +0000
Message-ID: <251521.patch.6407a0b5010f@nixpkgs.nixlore.dev>
In-Reply-To: <251521@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521/commits/6407a0b5010f411e28b6dcb86684c9731f6ef896
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de1abd04295b5..dd4deb4acd074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3853,6 +3853,8 @@ with pkgs;
 
   hakrawler = callPackage ../tools/security/hakrawler { };
 
+  harsh = callPackage ../applications/misc/harsh { };
+
   harvid = callPackage ../tools/video/harvid { };
 
   headset = callPackage ../applications/audio/headset { };
