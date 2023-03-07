From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teleport: 12.0.2 -> 12.1.0
Date: Tue, 07 Mar 2023 11:24:32 +0000
Message-ID: <219971.patch.43f2c5ef663a@nixpkgs.nixlore.dev>
In-Reply-To: <219971@nixpkgs.nixlore.dev>
References: <219971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219971/commits/43f2c5ef663ade65f947ef3f83b76da50590f0f6
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/12.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/teleport/12.nix b/pkgs/servers/teleport/12.nix
index 1182df971481..cf1bdf9cede3 100644
--- a/pkgs/servers/teleport/12.nix
+++ b/pkgs/servers/teleport/12.nix
@@ -1,8 +1,8 @@
 { callPackage, ... }@args:
 callPackage ./generic.nix ({
-  version = "12.0.2";
-  hash = "sha256-9RD4ETQEXnj3d5YID3f3BghwitdqfcDgNhsk8ixWTW4=";
-  vendorHash = "sha256-2sOELuMyg7w/rhnWvnwDiUOsjUfb56JdAbrTGKvGnjs=";
-  cargoHash = "sha256-1ScU5ywq8vz1sWHW2idBsWcB1Xs+aylukBm96dKrwL4=";
-  yarnHash = "sha256-ItRi5EkYrwNB1MIf9l3yyK1BX6vNpL2+H1BlN3Evibg=";
+  version = "12.1.0";
+  hash = "sha256-rM8ehf4Bb+IvbLLeZEfQZnq6ViAp4d3RiYv1lGYbrOc=";
+  vendorHash = "sha256-euzu6GROCZnmawLnh549ETlfLDqKFuUG9YM6klXO3z0=";
+  cargoHash = "sha256-p8N07EITd+EAMJxMqBtg+1kOuqa94e5c3NtT3Z4VL6g=";
+  yarnHash = "sha256-zwKjuP85VCCghpRdwGtaul9VtMF5ByMJ45QU7wgrteg=";
 } // builtins.removeAttrs args [ "callPackage" ])
