From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CODEOWNERS: maintainers for docker-tools
Date: Wed, 04 Nov 2020 10:54:42 +0000
Message-ID: <102749.patch.01895dfd5923@nixpkgs.nixlore.dev>
In-Reply-To: <102749@nixpkgs.nixlore.dev>
References: <102749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102749/commits/01895dfd59237f700950b6bacde494ae5d0e6630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 3ce1e940e5d5..c22b0eb0266e 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -206,6 +206,12 @@
 /nixos/tests/cri-o.nix                       @NixOS/podman @zowoq
 /nixos/tests/podman.nix                      @NixOS/podman @zowoq
 
+# Docker tools
+/pkgs/build-support/docker
+/nixos/tests/docker-tools-overlay.nix
+/nixos/tests/docker-tools.nix
+/doc/builders/images/dockertools.xml
+
 # Blockchains
 /pkgs/applications/blockchains  @mmahut
 
