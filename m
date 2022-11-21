From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-facebook: Use default Python platforms
Date: Mon, 21 Nov 2022 13:55:43 +0000
Message-ID: <202194.patch.5bdbc3642a35@nixpkgs.nixlore.dev>
In-Reply-To: <202194@nixpkgs.nixlore.dev>
References: <202194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202194/commits/5bdbc3642a353a5fccb43a9aafe611ca7b7de5a9
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no known compatibility issues so no reason to restrict it.

See the discussion in: https://github.com/NixOS/nixpkgs/pull/201357#issuecomment-1322087963
---
 pkgs/servers/mautrix-facebook/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
index c3e2eca2de37..e8eb6a8b86b6 100644
--- a/pkgs/servers/mautrix-facebook/default.nix
+++ b/pkgs/servers/mautrix-facebook/default.nix
@@ -58,7 +58,6 @@ python3.pkgs.buildPythonPackage rec {
     changelog = "https://github.com/mautrix/facebook/releases/tag/v${version}";
     description = "A Matrix-Facebook Messenger puppeting bridge";
     license = licenses.agpl3Plus;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ kevincox ];
   };
 }
