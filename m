From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] shavee: init at 0.5.1
Date: Fri, 10 Mar 2023 17:48:34 +0000
Message-ID: <220515.patch.f74e4d2d6549@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515/commits/f74e4d2d654905e0d7f9f6b1872769c6104a2fb7
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e489c0e37b8..606c026576d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33488,11 +33488,11 @@ with pkgs;
   sfxr = callPackage ../applications/audio/sfxr { };
 
   sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
-  
+
   shadowfox = callPackage ../tools/networking/shadowfox { };
- 
+
   shavee = callPackage ../applications/misc/shavee { };
-  
+
   shell_gpt = callPackage ../tools/misc/shell_gpt { };
 
   shfmt = callPackage ../tools/text/shfmt { };
