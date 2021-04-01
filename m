From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable airly tests
Date: Thu, 01 Apr 2021 19:38:25 +0000
Message-ID: <118280.patch.27f14259fc55@nixpkgs.nixlore.dev>
In-Reply-To: <118280@nixpkgs.nixlore.dev>
References: <118280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118280/commits/27f14259fc55b59cdf0d0a2b6cafb7e11f4b83ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5b5c63ee13de..88dde650e5af 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -177,6 +177,7 @@ in with py.pkgs; buildPythonApplication rec {
   # its dependencies packaged and listed in ./component-packages.nix.
   componentTests = [
     "accuweather"
+    "airly"
     "alert"
     "api"
     "auth"
