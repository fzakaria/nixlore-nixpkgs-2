From: "Marin Usalj" <marin2211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove from package list
Date: Sat, 27 Mar 2021 19:12:05 +0000
Message-ID: <117829.patch.a2bc84a4a2ed@nixpkgs.nixlore.dev>
In-Reply-To: <117829@nixpkgs.nixlore.dev>
References: <117829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117829/commits/a2bc84a4a2ed11b21be3f4d7d8bc586ef2f52369
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68ede4a7ef74..77b74038e1b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21337,7 +21337,6 @@ in
 
   maligned = callPackage ../development/tools/maligned { };
 
-  inter-ui = callPackage ../data/fonts/inter-ui { };
   inter = callPackage ../data/fonts/inter { };
 
   scientifica = callPackage ../data/fonts/scientifica { };
