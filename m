From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] shavee: init at 0.5.1
Date: Fri, 10 Mar 2023 17:48:24 +0000
Message-ID: <220515.patch.35a3da4c619a@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515/commits/35a3da4c619aaee929ededac501f78e07abd005b
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3800310f2c0b..c45e642d0a34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33357,6 +33357,8 @@ with pkgs;
   
   shell_gpt = callPackage ../tools/misc/shell_gpt { };
 
+  shavee = callPackage ../applications/misc/shavee { };
+
   shfmt = callPackage ../tools/text/shfmt { };
 
   shipments = callPackage ../applications/misc/shipments { };
