From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linuxPackages.nvidia_x11_open: remove temporarily due to evaluation issues
Date: Thu, 12 May 2022 05:47:30 +0000
Message-ID: <172660.patch.6959d265b8c9@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660/commits/6959d265b8c9cca53a9f5dafd435afec242d2c62
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fc32465fd65b..5a9098d6db45 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -358,7 +358,6 @@ in {
 
     # this is not a replacement for nvidia_x11
     # only the opensource kernel driver exposed for hydra to build
-    nvidia_x11_open        = nvidiaPackages.stable.open;
     nvidia_x11_beta_open   = nvidiaPackages.beta.open;
 
     openrazer = callPackage ../os-specific/linux/openrazer/driver.nix { };
