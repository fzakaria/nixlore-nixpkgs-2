From: "Rose Hogenson" <rhogenson@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/80] lutris: Include libnghttp2 in the FHS.
Date: Wed, 22 Mar 2023 09:05:41 +0000
Message-ID: <222506.patch.b6388ae3ee77@nixpkgs.nixlore.dev>
In-Reply-To: <222506@nixpkgs.nixlore.dev>
References: <222506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222506/commits/b6388ae3ee77d7fd38dbcba94414fd735a9292e6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library is needed for the lutris runtime version of curl.
---
 pkgs/applications/misc/lutris/fhsenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 075755bf217d..7a5333d22ba7 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -24,6 +24,9 @@ in buildFHSUserEnv {
     # Adventure Game Studio
     allegro dumb
 
+    # Curl
+    libnghttp2
+
     # Desmume
     lua agg soundtouch openal desktop-file-utils atk
 
