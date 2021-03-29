From: "Imran Hossain" <github@imranh.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correct typo in alias for inter font
Date: Mon, 29 Mar 2021 01:55:30 +0000
Message-ID: <117919.patch.d06923866d54@nixpkgs.nixlore.dev>
In-Reply-To: <117919@nixpkgs.nixlore.dev>
References: <117919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117919/commits/d06923866d54fb3977297919fc8c8b970b8f6ba6
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a typo made in 6493604b1eebed72fb0cf9a58be7a37f9a52ed12 in #117829
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fab7de30d4aa..040914662996 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -308,7 +308,7 @@ mapAliases ({
   inboxer = throw "inboxer has been removed as it is no longer maintained and no longer works as Google shut down the inbox service this package wrapped.";
   infiniband-diags = rdma-core; # added 2019-08-09
   inotifyTools = inotify-tools;
-  inte-ui = inter; # added 2021-03-27
+  inter-ui = inter; # added 2021-03-27
   i-score = throw "i-score has been removed: abandoned upstream."; # added 2020-11-21
   jamomacore = throw "jamomacore has been removed: abandoned upstream."; # added 2020-11-21
   jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # added 2021-03-15
