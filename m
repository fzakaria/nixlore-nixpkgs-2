From: =?utf-8?q?Tobias_K=C3=BCndig?= <tobias@offline.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added missing wgo entry to all-packages.nix
Date: Mon, 10 Jul 2023 07:10:52 +0000
Message-ID: <242604.patch.5e5070992644@nixpkgs.nixlore.dev>
In-Reply-To: <242604@nixpkgs.nixlore.dev>
References: <242604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242604/commits/5e507099264405aed301d6e6c8fc2d68f073d1ee
X-GitHub-Login: tobias-kuendig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75f7c262c4da..f4e125fb0d81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27923,6 +27923,8 @@ with pkgs;
 
   quicktemplate = callPackage ../development/tools/quicktemplate { };
 
+  wgo = callPackage ../development/tools/wgo { };
+
   linux_logo = callPackage ../tools/misc/linux-logo { };
 
   linux-pam = callPackage ../os-specific/linux/pam { };
