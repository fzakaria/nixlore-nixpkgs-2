From: "Connor Prussin" <connor@prussin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeowners: add cprussin as a codeowner for nodejs & deno
Date: Mon, 05 Oct 2020 21:48:13 +0000
Message-ID: <99666.patch.c5a757e26ee1@nixpkgs.nixlore.dev>
In-Reply-To: <99666@nixpkgs.nixlore.dev>
References: <99666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99666/commits/c5a757e26ee156b277d752b7a7c508a0ee7a9568
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 556dcd770ca6..6de64adc85f7 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -208,3 +208,8 @@
 /pkgs/development/compilers/go @kalbasit @Mic92 @zowoq
 /pkgs/development/go-modules   @kalbasit @Mic92 @zowoq
 /pkgs/development/go-packages  @kalbasit @Mic92 @zowoq
+
+# Nodejs & Deno
+/pkgs/development/node-packages @cprussin
+/pkgs/development/web/nodejs @cprussin
+/pkgs/development/web/deno @cprussin
