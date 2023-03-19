From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/75] elixir-ls: meta.mainProgram
Date: Sun, 19 Mar 2023 03:15:59 +0000
Message-ID: <221951.patch.001c0936da3c@nixpkgs.nixlore.dev>
In-Reply-To: <221951@nixpkgs.nixlore.dev>
References: <221951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221951/commits/001c0936da3c5f6c7d4648fca8134f5c52bb99c4
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/elixir-ls/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
index 037aba684819..6426091d8d43 100644
--- a/pkgs/development/beam-modules/elixir-ls/default.nix
+++ b/pkgs/development/beam-modules/elixir-ls/default.nix
@@ -70,6 +70,7 @@ mixRelease  {
     '';
     license = licenses.asl20;
     platforms = platforms.unix;
+    mainProgram = "elixir-ls";
     maintainers = teams.beam.members;
   };
   passthru.updateScript = nix-update-script { };
