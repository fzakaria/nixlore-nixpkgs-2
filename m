From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: Add roberth to Docker tools
Date: Wed, 04 Nov 2020 10:54:43 +0000
Message-ID: <102749.patch.bbcf9763cf83@nixpkgs.nixlore.dev>
In-Reply-To: <102749@nixpkgs.nixlore.dev>
References: <102749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102749/commits/bbcf9763cf832d88f698b5887c78f0dc67d3460a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index c22b0eb0266e..500d63b8cbfd 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -207,10 +207,10 @@
 /nixos/tests/podman.nix                      @NixOS/podman @zowoq
 
 # Docker tools
-/pkgs/build-support/docker
-/nixos/tests/docker-tools-overlay.nix
-/nixos/tests/docker-tools.nix
-/doc/builders/images/dockertools.xml
+/pkgs/build-support/docker                   @roberth
+/nixos/tests/docker-tools-overlay.nix        @roberth
+/nixos/tests/docker-tools.nix                @roberth
+/doc/builders/images/dockertools.xml         @roberth
 
 # Blockchains
 /pkgs/applications/blockchains  @mmahut
