From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] nix-required-mounts: cuda: /dev/video* may not exist and aren't relevant
Date: Wed, 20 Sep 2023 04:16:45 +0000
Message-ID: <256230.patch.ff430d16995c@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/ff430d16995ca3cc16cb971c6aa5eb37cae43872
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-required-mounts/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index e674539fb909..eded427635dc 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -10,7 +10,6 @@
       addOpenGLRunpath.driverLink
       "/dev/dri"
       "/dev/nvidia*"
-      "/dev/video*"
     ];
     nvidia-gpu.unsafeFollowSymlinks = true;
   }
