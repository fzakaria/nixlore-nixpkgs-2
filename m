From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] protege-distribution: extend desktop file for grouping
Date: Thu, 24 Jun 2021 16:59:05 +0000
Message-ID: <128027.patch.0cd20c12ec2a@nixpkgs.nixlore.dev>
In-Reply-To: <128027@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027/commits/0cd20c12ec2ab2583227cdfc007bf9909f1c166b
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying 'categories' allows Protege to be consistently grouped
inside application launcher submenus.
---
 pkgs/development/web/protege-distribution/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
index 8f2a570fd80a..3b885e651510 100644
--- a/pkgs/development/web/protege-distribution/default.nix
+++ b/pkgs/development/web/protege-distribution/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
       desktopName = "Protege Desktop";
       icon = "protege";
       comment = "OWL2 ontology editor";
+      categories = "Development";
       exec = "run-protege";
     })
   ];
