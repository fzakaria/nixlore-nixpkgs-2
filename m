From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/team-list: add 3 new members to LLVM
Date: Wed, 22 Mar 2023 21:19:18 +0000
Message-ID: <222609.patch.fa1175372bd1@nixpkgs.nixlore.dev>
In-Reply-To: <222609@nixpkgs.nixlore.dev>
References: <222609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222609/commits/fa1175372bd14201a507771ab53cb0478df56f4d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three of us have been working on getting the different LLVM
versions in sync, and discussing plans for 16, 17, and upgrading the
default.  Being notified of PRs will be useful, so that we can make
sure that new PRs don't introduce further unnecessary deltas between
different LLVM versions, which has been a problem so far.
---
 maintainers/team-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ae14865d484c..173ad98263f9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -428,6 +428,9 @@ with lib.maintainers; {
       ericson2314
       lovek323
       primeos
+      qyliss
+      raitobezarius
+      rrbutani
       sternenseemann
     ];
     scope = "Maintain LLVM package sets and related packages";
