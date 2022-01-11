From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! WIP
Date: Tue, 11 Jan 2022 17:23:58 +0000
Message-ID: <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610/commits/ae9524ebec5911cddb45052ed3c17ae11d0069cc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 5366ae4a46cc..d0bfcb9e7064 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -88,14 +88,13 @@ in {
       };
       default = settings_default;
       description = ''
-        Highly experimental!!!
-        Nix-based (RFC 42) configuration for Knot Resolver.
+        Nix-based (RFC 42) configuration for Knot Resolver 6.x.
 
         FIXME many issues, e.g.:
          - old listen{Plain,TLS,DoH} config gets silently ignored
 
-        <link xlink:href="https://example.com/docs/foo"/>
-        for supported values.
+        For configuration reference (described as YAML) see
+        <https://www.knot-resolver.cz/documentation/latest/config-overview.html>
       '';
     };
     extraConfig = lib.mkOption {
