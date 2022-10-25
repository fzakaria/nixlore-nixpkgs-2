From: "SebastienDeriaz" <71486197+SebastienDeriaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartus-prime-lite: add missing library
Date: Tue, 25 Oct 2022 13:52:18 +0000
Message-ID: <197742.patch.9977bc58d88a@nixpkgs.nixlore.dev>
In-Reply-To: <197742@nixpkgs.nixlore.dev>
References: <197742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197742/commits/9977bc58d88a560c32764db837aa882f6f3b41f6
X-GitHub-Login: SebastienDeriaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/quartus-prime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d8e57fdb508f..50eacf97bf85 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -44,6 +44,7 @@ in buildFHSUserEnv rec {
     xorg.libXext
     xorg.libXrender
     libudev0-shim
+    libxcrypt
   ];
 
   passthru = { inherit unwrapped; };
