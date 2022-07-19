From: "Yu Matsuzawa" <ymtszw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: upgrade R24 to 24.3.4.2
Date: Tue, 19 Jul 2022 17:54:33 +0000
Message-ID: <182118.patch.e11fb00b4ea3@nixpkgs.nixlore.dev>
In-Reply-To: <182118@nixpkgs.nixlore.dev>
References: <182118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182118/commits/e11fb00b4ea36c4444785864f7f739f59788e880
X-GitHub-Login: ymtszw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R24.nix b/pkgs/development/interpreters/erlang/R24.nix
index b86667ec1e76..99fc05771ca2 100644
--- a/pkgs/development/interpreters/erlang/R24.nix
+++ b/pkgs/development/interpreters/erlang/R24.nix
@@ -3,6 +3,6 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "24.2";
-  sha256 = "10s57v2i2qqyg3gddm85n3crzrkikl4zfwgzqmxjzdynsyb4xg68";
+  version = "24.3.4.2";
+  sha256 = "10gym0bdmrk0dph8gyy3nf38lgapxnwmpjdkpaak31d74caf230a";
 }
