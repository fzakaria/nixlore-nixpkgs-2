From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level: add a type for warnUndeclaredOptions
Date: Sun, 11 Sep 2022 07:35:45 +0000
Message-ID: <190751.patch.06a6e9942bb5@nixpkgs.nixlore.dev>
In-Reply-To: <190751@nixpkgs.nixlore.dev>
References: <190751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190751/commits/06a6e9942bb54fd0c964ece919a9be3e48c87b2f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://hydra.nixos.org/build/190091926/nixlog/1
---
 pkgs/top-level/config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 0ab29d851636..4fedad00f24b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -35,6 +35,7 @@ let
 
     warnUndeclaredOptions = mkOption {
       description = "Whether to warn when <literal>config</literal> contains an unrecognized attribute.";
+      type = types.bool;
       default = false;
     };
 
