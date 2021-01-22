From: "Arjun Velagapudi" <arjunvelagapudi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed editorconfig
Date: Fri, 22 Jan 2021 22:24:19 +0000
Message-ID: <110549.patch.26362632ed1a@nixpkgs.nixlore.dev>
In-Reply-To: <110549@nixpkgs.nixlore.dev>
References: <110549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110549/commits/26362632ed1a431ae446ccc9f879833f68c8d215
X-GitHub-Login: arjunv27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/composition.nix   | 2 +-
 pkgs/development/node-packages/node-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
index c970861a86f0..c43e7cc7f25c 100644
--- a/pkgs/development/node-packages/composition.nix
+++ b/pkgs/development/node-packages/composition.nix
@@ -14,4 +14,4 @@ in
 import ./node-packages.nix {
   inherit (pkgs) fetchurl fetchgit;
   inherit nodeEnv;
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index c556b92521e9..9f72c70de619 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -110798,4 +110798,4 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-}
\ No newline at end of file
+}
