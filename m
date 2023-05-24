From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: Remove myself from some teams
Date: Wed, 24 May 2023 15:23:28 +0000
Message-ID: <233839.patch.337dd038e8b7@nixpkgs.nixlore.dev>
In-Reply-To: <233839@nixpkgs.nixlore.dev>
References: <233839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233839/commits/337dd038e8b7ab32cedc308c5d6f2bf440c6f1fd
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't run a jitsi instance anymore.

The npm-related changes I get pinged about through the node team are rarely actionable for me. If it is about packages or tooling I wrote I can be pinged by ofborg directly.
---
 maintainers/team-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index cbf4b0dc480d..294b7e51717b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -383,7 +383,6 @@ with lib.maintainers; {
     members = [
       cleeyv
       ryantm
-      yuka
     ];
     scope = "Maintain Jitsi.";
     shortName = "Jitsi";
@@ -594,7 +593,6 @@ with lib.maintainers; {
       lilyinstarlight
       marsam
       winter
-      yuka
     ];
     scope = "Maintain Node.js runtimes and build tooling.";
     shortName = "Node.js";
