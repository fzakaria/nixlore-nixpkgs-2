From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darktile: add aarch64-linux to badPlatforms
Date: Sun, 08 Oct 2023 23:21:40 +0000
Message-ID: <259867.patch.3bff45aac60a@nixpkgs.nixlore.dev>
In-Reply-To: <259867@nixpkgs.nixlore.dev>
References: <259867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259867/commits/3bff45aac60acab116d35195aa9f53390bf401a1
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/darktile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
index d300853ee4a5..2aaa68801cb7 100644
--- a/pkgs/applications/terminal-emulators/darktile/default.nix
+++ b/pkgs/applications/terminal-emulators/darktile/default.nix
@@ -48,6 +48,8 @@ buildGoModule rec {
     downloadPage = "https://github.com/liamg/darktile/releases";
     changelog = "https://github.com/liamg/darktile/releases/tag/v${version}";
     license = licenses.mit;
+    platforms = platforms.linux;
+    badPlatforms = [ "aarch64-linux" ];
     maintainers = with maintainers; [ mikaelfangel ];
     mainProgram = "darktile";
   };
