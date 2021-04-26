From: "Mihai Fufezan" <36706276+fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/graphics/openboard/default.nix
Date: Mon, 26 Apr 2021 08:29:25 +0000
Message-ID: <120701.patch.e2da9e634d2d@nixpkgs.nixlore.dev>
In-Reply-To: <120701@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701/commits/e2da9e634d2d56fcf76800cc4bf719f52da1936f
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/graphics/openboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index e1dda5000fa4..fefe34dc097b 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -76,7 +76,7 @@ in mkDerivation rec {
       name = "OpenBoard";
       exec = "OpenBoard %f";
       icon = "OpenBoard";
-      comment = "";
+      comment = "OpenBoard, an interactive white board application";
       desktopName = "OpenBoard";
       mimeType = "application/ubz";
       categories = "Education;";
