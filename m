From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapWatcom: inherit compiler's meta
Date: Fri, 10 Dec 2021 13:11:00 +0000
Message-ID: <150057.patch.53d2e5a40784@nixpkgs.nixlore.dev>
In-Reply-To: <150057@nixpkgs.nixlore.dev>
References: <150057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150057/commits/53d2e5a40784aa1810b05c68d8f395c655f71aac
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/open-watcom/wrapper.nix b/pkgs/development/compilers/open-watcom/wrapper.nix
index 423ce4b26472..94cca7ab34ce 100644
--- a/pkgs/development/compilers/open-watcom/wrapper.nix
+++ b/pkgs/development/compilers/open-watcom/wrapper.nix
@@ -123,6 +123,8 @@ let
           '';
         };
       };
+
+      inherit (open-watcom) meta;
     };
 in
 lib.makeOverridable wrapper
