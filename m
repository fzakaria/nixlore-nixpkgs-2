From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zero-ice: skip patchPhase
Date: Wed, 23 Sep 2020 10:19:21 +0000
Message-ID: <98551.patch.3cd057810042@nixpkgs.nixlore.dev>
In-Reply-To: <98551@nixpkgs.nixlore.dev>
References: <98551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98551/commits/3cd057810042bab22f29c768649b0d094e6ec8b0
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zeroc-ice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
index 9c9c5a6b0011..6d032c64ad94 100644
--- a/pkgs/development/libraries/zeroc-ice/default.nix
+++ b/pkgs/development/libraries/zeroc-ice/default.nix
@@ -15,6 +15,8 @@ let
       sha256 = "1psryc2ql1cp91xd3f8jz84mdaqvwzkdq2pr96nwn03ds4cd88wh";
     };
 
+    patches = [ ];
+
     installFlags = [ "PREFIX=$(out)" ];
   });
 
