From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer-list: add raitobezarius supportedArchitecture
Date: Wed, 23 Aug 2023 17:40:15 +0000
Message-ID: <251008.patch.496ebd91945d@nixpkgs.nixlore.dev>
In-Reply-To: <251008@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008/commits/496ebd91945deaff2fbf603b93afb3c8969afd2a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303120545

Here, I suggest what architectures I commit to maintain for
my own packages.
---
 maintainers/maintainer-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 39fb1ca3b58d9..34797b3606f7d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14099,6 +14099,8 @@
     github = "RaitoBezarius";
     githubId = 314564;
     name = "Ryan Lahfa";
+    supportedArchitectures = [ "x86_64-linux" "riscv64-linux" ];
+    limitedSupportedArchitectures = [ "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
   rakesh4g = {
     email = "rakeshgupta4u@gmail.com";
