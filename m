From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/macos-builder: Remove unnecessary paragraph
Date: Tue, 27 Dec 2022 11:27:21 +0000
Message-ID: <207958.patch.91050a9d9d21@nixpkgs.nixlore.dev>
In-Reply-To: <207958@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958/commits/91050a9d9d21c18660da4b5cc88a3c9b2b23adda
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was considering the broader context of stateVersion, but the
macos builder does not enable documentation, making this paragraph
a distraction.
---
 nixos/modules/profiles/macos-builder.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index ee76112a094c..a981814730a1 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -115,11 +115,6 @@ in
       has a dependency on stateVersion.
 
         nix-instantiate --attr darwin.builder --show-trace
-
-      If this error occurred while evaluating the static part of the option
-      documentation, the problem may be fixed by adding defaultText to an option.
-      Otherwise, the dependency should be removed. As a last resort, stateVersion
-      may be hardcoded in the darwin.builder package by replacing this exception.
     '');
   };
 
