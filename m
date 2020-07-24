From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kepubify: run checks
Date: Fri, 24 Jul 2020 00:24:55 +0000
Message-ID: <93728.patch.f98cccb98aa9@nixpkgs.nixlore.dev>
In-Reply-To: <93728@nixpkgs.nixlore.dev>
References: <93728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93728/commits/f98cccb98aa9da1aff91be9a83c4907c77461f27
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kepubify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/kepubify/default.nix b/pkgs/tools/misc/kepubify/default.nix
index 6f8dbb21e1c2..7a653cb846dd 100644
--- a/pkgs/tools/misc/kepubify/default.nix
+++ b/pkgs/tools/misc/kepubify/default.nix
@@ -17,6 +17,8 @@ buildGoModule rec {
 
   excludedPackages = [ "kobotest" ];
 
+  doCheck = true;
+
   meta = with lib; {
     description = "EPUB to KEPUB converter";
     homepage = "https://pgaskin.net/kepubify";
