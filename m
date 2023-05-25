From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rippled: mark as insecure
Date: Thu, 25 May 2023 21:54:34 +0000
Message-ID: <234083.patch.1ebd98fe8c11@nixpkgs.nixlore.dev>
In-Reply-To: <234083@nixpkgs.nixlore.dev>
References: <234083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234083/commits/1ebd98fe8c115f671826b5684a8ce456b522de72
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
