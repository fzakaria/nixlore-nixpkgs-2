From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/46] jansson: add marsam to maintainers
Date: Wed, 15 Jun 2022 05:43:37 +0000
Message-ID: <177716.patch.31d40705e829@nixpkgs.nixlore.dev>
In-Reply-To: <177716@nixpkgs.nixlore.dev>
References: <177716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177716/commits/31d40705e8298694aa2fc9ec49ab61cf0cd88e5d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b6596c426cf3c3e0bf4b588571bfc8b74c93f33)
---
 pkgs/development/libraries/jansson/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/jansson/default.nix b/pkgs/development/libraries/jansson/default.nix
index 04921e5d0a50..44d48329fad0 100644
--- a/pkgs/development/libraries/jansson/default.nix
+++ b/pkgs/development/libraries/jansson/default.nix
@@ -19,5 +19,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/akheron/jansson/raw/v${version}/CHANGES";
     license = licenses.mit;
     platforms = platforms.all;
+    maintainers = [ maintainers.marsam ];
   };
 }
