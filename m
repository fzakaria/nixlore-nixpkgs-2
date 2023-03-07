From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teleport: add justinas to maintainers
Date: Tue, 07 Mar 2023 11:24:33 +0000
Message-ID: <219971.patch.5b9628a9ed38@nixpkgs.nixlore.dev>
In-Reply-To: <219971@nixpkgs.nixlore.dev>
References: <219971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219971/commits/5b9628a9ed381e34171c88cd8f17f1b6b7614dcc
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index a811204e09ab..8c7b5d9bacb3 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -159,7 +159,7 @@ buildGoModule rec {
     description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
     homepage = "https://goteleport.com/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ sigma tomberek freezeboy ];
+    maintainers = with maintainers; [ justinas sigma tomberek freezeboy ];
     platforms = platforms.unix;
   };
 }
