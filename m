From: "Trolli Schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] code style adjustment
Date: Mon, 21 Jun 2021 23:59:52 +0000
Message-ID: <127728.patch.7838b517411b@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728/commits/7838b517411b8bfe5f4911e321980a471bd7f0c4
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/kde/kontact.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/kontact.nix b/pkgs/applications/kde/kontact.nix
index e39ca3dc0bfe..8464bf6a03d7 100644
--- a/pkgs/applications/kde/kontact.nix
+++ b/pkgs/applications/kde/kontact.nix
@@ -21,8 +21,7 @@ mkDerivation {
     kcmutils kcrash kdbusaddons kparts kwindowsystem
     akonadi grantleetheme kontactinterface kpimtextedit
     mailcommon libkdepim pimcommon
-  ]
-  ++ pimExternalApplications.kmailApplications;
+  ] ++ pimExternalApplications.kmailApplications;
   # create wrapper for being able to call external executables,
   # please concatenate the external dependencies of all PIM components specified in `pimExternalApplications`
   postFixup = ''
