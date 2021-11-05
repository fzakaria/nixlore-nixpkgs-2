From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/57] haskellPackages.hadolint: remove override
Date: Fri, 05 Nov 2021 06:45:23 +0000
Message-ID: <144707.patch.12e5c6505e5a@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707/commits/12e5c6505e5af28a23ba8119ede280e47284d453
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hadolint depends on a docker version we don't package. Will have to wait
until the next release for it to work with language-docker-10.3.0.0
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 316ae601c013..17ca03211965 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1836,6 +1836,7 @@ broken-packages:
   - haddock-cheatsheet
   - haddock-leksah
   - haddock-test
+  - hadolint
   - hadoop-formats
   - hadoop-rpc
   - hafar
