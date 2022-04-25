From: "=" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/CODEOWNERS: add IvarWithoutBones for dotnet
Date: Mon, 25 Apr 2022 18:51:12 +0000
Message-ID: <170305.patch.83677514e6f9@nixpkgs.nixlore.dev>
In-Reply-To: <170305@nixpkgs.nixlore.dev>
References: <170305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170305/commits/83677514e6f9bb827b8c593c154db11e06fcfd4f
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 2b6f7ff5fe32..28bfe7c1fd55 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -285,3 +285,7 @@
 /nixos/modules/services/misc/matrix-conduit.nix            @piegamesde
 /nixos/tests/matrix-appservice-irc.nix                     @piegamesde
 /nixos/tests/matrix-conduit.nix                            @piegamesde
+
+# Dotnet
+/pkgs/build-support/dotnet          @IvarWithoutBones
+/pkgs/development/compilers/dotnet  @IvarWithoutBones
