From: "Kim Brose" <2803622+HarHarLinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update unifi.nix
Date: Sun, 20 Nov 2022 13:29:27 +0000
Message-ID: <202048.patch.960476dcb287@nixpkgs.nixlore.dev>
In-Reply-To: <202048@nixpkgs.nixlore.dev>
References: <202048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202048/commits/960476dcb2870c9db0866ffcc818b0fa2979f8f8
X-GitHub-Login: HarHarLinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index d30f7c89633b..f9fc6c432065 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -97,6 +97,7 @@ in
       # https://help.ubnt.com/hc/en-us/articles/218506997
       allowedTCPPorts = [
         8080  # Port for UAP to inform controller.
+        8443  # Port used for application GUI/API as seen in a web browser.
         8880  # Port for HTTP portal redirect, if guest portal is enabled.
         8843  # Port for HTTPS portal redirect, ditto.
         6789  # Port for UniFi mobile speed test.
