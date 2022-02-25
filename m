From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaphor: mark as broken
Date: Fri, 25 Feb 2022 04:06:48 +0000
Message-ID: <161775.patch.23022fe48810@nixpkgs.nixlore.dev>
In-Reply-To: <161775@nixpkgs.nixlore.dev>
References: <161775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161775/commits/23022fe4881082c33c13b52ff962b41ec98bd714
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gaphor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 6105b07c3450..1a82ce114717 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -57,6 +57,7 @@ buildPythonApplication rec {
   '';
 
   meta = with lib; {
+    broken = true; # Current dependencies are too new and the application does not work
     description = "Simple modeling tool written in Python";
     maintainers = with maintainers; [ wolfangaukang ];
     homepage = "https://github.com/gaphor/gaphor";
