From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/54] apple_sdk.frameworks: Add Speech
Date: Fri, 06 Nov 2020 07:45:44 +0000
Message-ID: <103002.patch.fa25d32eed1d@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/fa25d32eed1d78fcc6d1dd531509ad3d3801094d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index d8d3d0b50db3..ae3cde905140 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -101,6 +101,8 @@ with frameworks; with libs; {
   SecurityInterface       = [ Security ];
   ServiceManagement       = [ Security ];
   Social                  = [];
+  # Available with SDK 10.15
+  Speech                  = [];
   SpriteKit               = [];
   StoreKit                = [];
   SyncServices            = [];
