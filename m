From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] storj-uplink: add ldflags
Date: Sat, 09 Sep 2023 23:04:45 +0000
Message-ID: <254305.patch.a3f9f41fb870@nixpkgs.nixlore.dev>
In-Reply-To: <254305@nixpkgs.nixlore.dev>
References: <254305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254305/commits/a3f9f41fb870ac75e8eb640e3a956a9fbb2486a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/storj-uplink/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sync/storj-uplink/default.nix b/pkgs/applications/networking/sync/storj-uplink/default.nix
index 0d2aad3c81e1..65b9630fd5a0 100644
--- a/pkgs/applications/networking/sync/storj-uplink/default.nix
+++ b/pkgs/applications/networking/sync/storj-uplink/default.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-gskOhLdrRzbvZwuOlm04fjeSXhNr/cqVGejEPZVtuBk=";
 
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "Command-line tool for Storj";
     homepage = "https://storj.io";
