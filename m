From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbw: Enable fzf/rofi/pass support by default
Date: Tue, 14 Dec 2021 08:22:02 +0000
Message-ID: <150646.patch.d247b25b0865@nixpkgs.nixlore.dev>
In-Reply-To: <150646@nixpkgs.nixlore.dev>
References: <150646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150646/commits/d247b25b08658fb9a2dfcc87a359a30e288a6272
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rbw/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
index 919fda9c67c5..17fdf8da4c59 100644
--- a/pkgs/tools/security/rbw/default.nix
+++ b/pkgs/tools/security/rbw/default.nix
@@ -10,17 +10,17 @@
 , libiconv
 
   # rbw-fzf
-, withFzf ? false
+, withFzf ? true
 , fzf
 , perl
 
   # rbw-rofi
-, withRofi ? false
+, withRofi ? true
 , rofi
 , xclip
 
   # pass-import
-, withPass ? false
+, withPass ? true
 , pass
 }:
 
