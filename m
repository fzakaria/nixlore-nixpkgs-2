From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydron: mark as vulnerable to CVE-2023-4863
Date: Tue, 19 Sep 2023 20:59:41 +0000
Message-ID: <256181.patch.cec6bc93977a@nixpkgs.nixlore.dev>
In-Reply-To: <256181@nixpkgs.nixlore.dev>
References: <256181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256181/commits/cec6bc93977a970caf009cc874da739dd085c25b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd45d4a3cbe3184240a20fa0c48d6ffa287d424d)
---
 pkgs/servers/hydron/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
index d0614dec6c10..9a3381843b55 100644
--- a/pkgs/servers/hydron/default.nix
+++ b/pkgs/servers/hydron/default.nix
@@ -31,6 +31,7 @@ buildGoModule rec {
     homepage = "https://github.com/bakape/hydron";
     description = "High performance media tagger and organizer";
     license = with licenses; [ lgpl3Plus ];
+    knownVulnerabilities = [ "CVE-2023-4863" ];  # Via https://github.com/chai2010/webp dep
     maintainers = with maintainers; [ Madouura ];
   };
 }
