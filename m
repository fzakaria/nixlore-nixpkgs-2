From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/applications/misc/remarkable/rmview/default.nix
Date: Fri, 08 Jan 2021 17:28:52 +0000
Message-ID: <108798.patch.3b03c18dc8c9@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798/commits/3b03c18dc8c95f0c31dec07ad7c73a77dfba652e
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
---
 pkgs/applications/misc/remarkable/rmview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index cf6aebeba963..3148bf0ccf39 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
+{ stdenv, lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
 
 python3Packages.buildPythonApplication rec {
   pname = "rmview";
