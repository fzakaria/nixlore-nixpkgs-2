From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] k3s: fix date of aliases
Date: Wed, 22 Mar 2023 20:08:20 +0000
Message-ID: <222604.patch.96ba0ddfdec6@nixpkgs.nixlore.dev>
In-Reply-To: <222604@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604/commits/96ba0ddfdec69f401023d0f35f73d09d4f2920cb
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c127962ef06..6aabba440000 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -741,9 +741,9 @@ mapAliases ({
   ### K ###
 
   k3d = throw "k3d has been removed because it was broken and has seen no release since 2016"; # Added 2022-01-04
-  k3s_1_23 = throw "k3s_1_23 has been deprecated in favor of the latest stable version"; # Added 2023-04-29
-  k3s_1_24 = throw "k3s_1_24 has been deprecated in favor of the latest stable version"; # Added 2023-04-29
-  k3s_1_25 = throw "k3s_1_25 has been deprecated in favor of the latest stable version"; # Added 2023-04-29
+  k3s_1_23 = throw "k3s_1_23 has been deprecated in favor of the latest stable version"; # Added 2023-03-30
+  k3s_1_24 = throw "k3s_1_24 has been deprecated in favor of the latest stable version"; # Added 2023-03-30
+  k3s_1_25 = throw "k3s_1_25 has been deprecated in favor of the latest stable version"; # Added 2023-03-30
   k9copy = throw "k9copy has been removed from nixpkgs, as there is no upstream activity"; # Added 2020-11-06
   kafkacat = kcat; # Added 2021-10-07
   kbdKeymaps = throw "kbdKeymaps is not needed anymore since dvp and neo are now part of kbd"; # Added 2021-04-11
