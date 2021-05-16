From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpv: break hash of patch
Date: Sun, 16 May 2021 13:18:00 +0000
Message-ID: <123243.patch.803c42b65baf@nixpkgs.nixlore.dev>
In-Reply-To: <123243@nixpkgs.nixlore.dev>
References: <123243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123243/commits/803c42b65bafee6eaa0190c012b0d058898cbc22
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 99cb08a02a0b..22ee1e6832cc 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -108,7 +108,7 @@ in stdenv.mkDerivation rec {
     # To make mpv build with libplacebo 3.104.0:
     (fetchpatch { # vo_gpu: placebo: update for upstream API changes
       url = "https://github.com/mpv-player/mpv/commit/7c4465cefb27d4e0d07535d368febdf77b579566.patch";
-      sha256 = "1yfc6220ak5kc5kf7zklmsa944nr9q0qaa27l507pgrmvcyiyzrx";
+      sha256 = "1yfc6220ak5kc5kf7zklmsa944nr9q0qaa27l506pgrmvcyiyzrx";
     })
   ];
 
