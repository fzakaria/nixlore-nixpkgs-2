From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rippled: mark as insecure
Date: Fri, 26 May 2023 07:11:27 +0000
Message-ID: <234159.patch.10e361c1c47b@nixpkgs.nixlore.dev>
In-Reply-To: <234159@nixpkgs.nixlore.dev>
References: <234159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234159/commits/10e361c1c47b2893e0f285fe3c0de4f18c62f51c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ebd98fe8c115f671826b5684a8ce456b522de72)
---
 pkgs/servers/rippled/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
index d781f92d45e9..9747e3475842 100644
--- a/pkgs/servers/rippled/default.nix
+++ b/pkgs/servers/rippled/default.nix
@@ -163,5 +163,6 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ offline RaghavSood ];
     license = licenses.isc;
     platforms = [ "x86_64-linux" ];
+    knownVulnerabilities = [ "CVE-2022-29077" ];
   };
 }
