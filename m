From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shfmt: test
Date: Sun, 20 Feb 2022 20:59:16 +0000
Message-ID: <161107.patch.9c4fd5d4d2a8@nixpkgs.nixlore.dev>
In-Reply-To: <161107@nixpkgs.nixlore.dev>
References: <161107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161107/commits/9c4fd5d4d2a8b4f3a46ea6203818d0c25c366074
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/shfmt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
index 061e1f709ebb..ad16aa3d70ff 100644
--- a/pkgs/tools/text/shfmt/default.nix
+++ b/pkgs/tools/text/shfmt/default.nix
@@ -16,6 +16,7 @@ buildGoModule rec {
   subPackages = [ "cmd/shfmt" ];
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+  runVend = true;
 
   nativeBuildInputs = [ installShellFiles scdoc ];
 
