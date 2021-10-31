From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] unstable job: fix after thunderbird switch
Date: Sun, 31 Oct 2021 06:44:33 +0000
Message-ID: <143942.patch.12c1c3baf0b8@nixpkgs.nixlore.dev>
In-Reply-To: <143942@nixpkgs.nixlore.dev>
References: <143942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143942/commits/12c1c3baf0b8fd938412c8abdc276a5f0aca2a97
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also switched to unwrapped thunderbird on nixpkgs master
in commit 8b1c14045d51.
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0b18dd1ecf26..b347ce2c8893 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -104,7 +104,7 @@ let
               jobs.nix-info.x86_64-linux
               jobs.nix-info-tested.x86_64-linux
               # Ensure that X11/GTK are in order.
-              jobs.thunderbird.x86_64-linux
+              jobs.thunderbird-91-unwrapped.x86_64-linux
               jobs.cachix.x86_64-linux
 
               /*
