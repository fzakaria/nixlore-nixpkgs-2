From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] okteta: use libsForQt512
Date: Thu, 22 Oct 2020 19:23:32 +0000
Message-ID: <101411.patch.01a0f963f246@nixpkgs.nixlore.dev>
In-Reply-To: <101411@nixpkgs.nixlore.dev>
References: <101411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101411/commits/01a0f963f246e0828336b1e432e2c3776e9e76a9
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca265646555b..80e1710f5a3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21620,7 +21620,7 @@ in
     spectacle
     yakuake;
 
-  okteta = libsForQt5.callPackage ../applications/editors/okteta { };
+  okteta = libsForQt512.callPackage ../applications/editors/okteta { };
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
 
