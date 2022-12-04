From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] notmuch: added to pkgs/top-level/all-packages.nix
Date: Sun, 04 Dec 2022 14:44:10 +0000
Message-ID: <204485.patch.b2282869dc2f@nixpkgs.nixlore.dev>
In-Reply-To: <204485@nixpkgs.nixlore.dev>
References: <204485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204485/commits/b2282869dc2f013e7b866b0145a192a5a24ef023
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e44595cf8c48d4d2e71124b3411f55e167738fd)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dbc5e9756df..6e35848593bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30973,6 +30973,8 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
+  notmuch-mailmover = callPackage ../applications/networking/mailreaders/notmuch/notmuch-mailmover.nix { };
+
   notejot = callPackage ../applications/misc/notejot { };
 
   notmuch-mutt = callPackage ../applications/networking/mailreaders/notmuch/mutt.nix { };
