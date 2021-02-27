From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/package-management/nix/default.nix
Date: Sat, 27 Feb 2021 22:57:20 +0000
Message-ID: <114602.patch.96a62db50e1b@nixpkgs.nixlore.dev>
In-Reply-To: <114602@nixpkgs.nixlore.dev>
References: <114602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114602/commits/96a62db50e1bcc49623f06e09c667702171094be
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 5244cf22f410..c3d8655861f8 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -40,7 +40,7 @@ common =
       outputs = [ "out" "dev" "man" "doc" ];
 
       nativeBuildInputs =
-        [ pkg-config utillinux ]
+        [ pkg-config util-linux ]
         ++ lib.optionals is24
           [ autoreconfHook
             autoconf-archive
