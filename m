From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jackett: add changelog
Date: Tue, 21 Feb 2023 22:20:04 +0000
Message-ID: <217577.patch.36a399fff8e8@nixpkgs.nixlore.dev>
In-Reply-To: <217577@nixpkgs.nixlore.dev>
References: <217577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217577/commits/36a399fff8e8ffc98604ae9f4f5948ee896c6eb8
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index bb4a946edb15..d33a18ac98b6 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -41,6 +41,7 @@ buildDotnetModule rec {
   meta = with lib; {
     description = "API Support for your favorite torrent trackers";
     homepage = "https://github.com/Jackett/Jackett/";
+    changelog = "https://github.com/Jackett/Jackett/releases/tag/v${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ edwtjo nyanloutre purcell ];
   };
