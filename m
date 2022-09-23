From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmrender-resurrect: mark broken
Date: Fri, 23 Sep 2022 16:24:30 +0000
Message-ID: <192642.patch.367cdbbb2d9e@nixpkgs.nixlore.dev>
In-Reply-To: <192642@nixpkgs.nixlore.dev>
References: <192642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192642/commits/367cdbbb2d9ed6f5a5be8520a6f9dd24cde7ac3d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gmrender-resurrect/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
index 28125ce113da..391ab32ba1d9 100644
--- a/pkgs/tools/networking/gmrender-resurrect/default.nix
+++ b/pkgs/tools/networking/gmrender-resurrect/default.nix
@@ -32,5 +32,7 @@ in
       license = licenses.gpl2Plus;
       platforms = platforms.linux;
       maintainers = with maintainers; [ koral hzeller ];
+      # fatal error: ithread.h: No such file or directory
+      broken = true; # at 2022-09-23
     };
   }
