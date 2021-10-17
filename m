From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kernel-generic: add libre kernels to the test matrix
Date: Sun, 17 Oct 2021 08:11:00 +0000
Message-ID: <141952.patch.1e640f1c9763@nixpkgs.nixlore.dev>
In-Reply-To: <141952@nixpkgs.nixlore.dev>
References: <141952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141952/commits/1e640f1c9763fd0619c826e12584cad3ba4596a2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kernel-generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 192dc810d7ad..d316a46d75d6 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -38,6 +38,9 @@ let
       linuxPackages_5_4_hardened
       linuxPackages_5_10_hardened
 
+      linuxPackages_latest-libre
+      linuxPackages-libre
+
       linuxPackages_testing;
   };
 
