From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inklecate: don't build on aarch64 platforms
Date: Fri, 14 Jan 2022 08:57:08 +0000
Message-ID: <154991.patch.eb3c27bf67c2@nixpkgs.nixlore.dev>
In-Reply-To: <154991@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991/commits/eb3c27bf67c2904ec539c4a0f8add33d35144e6a
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/inklecate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
index 9c2b886e9b8b..32b91f5ddfec 100644
--- a/pkgs/development/compilers/inklecate/default.nix
+++ b/pkgs/development/compilers/inklecate/default.nix
@@ -37,6 +37,7 @@ buildDotnetModule rec {
     downloadPage = "https://github.com/inkle/ink/";
     license = licenses.mit;
     platforms = platforms.unix;
+    badPlatforms = platforms.aarch64;
     maintainers = with maintainers; [ shreerammodi ];
   };
 }
