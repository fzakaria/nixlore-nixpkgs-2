From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! wezterm: update to revision on 2020-12-15
Date: Tue, 15 Dec 2020 18:40:15 +0000
Message-ID: <106976.patch.07eabc4f69f6@nixpkgs.nixlore.dev>
In-Reply-To: <106976@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976/commits/07eabc4f69f63b6d91c6e66d4fe7871fa8e29bd8
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 8f71d438c946..aef4f629a180 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage {
     fetchSubmodules = true;
     sha256 = "0p4krjc7k31k9qdc23g26rja9xqpm94dcv1vk7a73sr2dlfj06hn";
   };
-  cargoSha256 = "0cv7bi57pwv221pp7fw9k80wcias8wl024sxi0znkj6wrvrsyarx";
+  cargoSha256 = "0r6bgxx5qcbxy1qc3igvjp33in60ll45rsnbh2lc643a3pfkgrr6";
 
   nativeBuildInputs = [
     pkg-config
