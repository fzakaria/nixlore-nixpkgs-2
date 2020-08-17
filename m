From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] dapr-cli: set doCheck = false
Date: Mon, 17 Aug 2020 03:52:42 +0000
Message-ID: <95643.patch.41f604ced942@nixpkgs.nixlore.dev>
In-Reply-To: <95643@nixpkgs.nixlore.dev>
References: <95643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95643/commits/41f604ced9427205ea4c025458995bfe47e775de
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dapr/cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
index 2821af2927a7..ef61edcbb8dd 100644
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ b/pkgs/development/tools/dapr/cli/default.nix
@@ -16,6 +16,8 @@ in buildGoModule {
     rev = "v${version}";
   };
 
+  doCheck = false;
+
   postInstall = ''
     mv $out/bin/cli $out/bin/dapr
   '';
