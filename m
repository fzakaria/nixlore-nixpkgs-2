From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] Add myself as a code owner
Date: Sat, 25 Mar 2023 01:14:00 +0000
Message-ID: <222981.patch.f0bd959132aa@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/f0bd959132aa87424c7a47d232a944bb672b29eb
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 2aec0fbc6759..8a461574a135 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -29,6 +29,7 @@
 /lib/debug.nix              @edolstra @Profpatsch
 /lib/asserts.nix            @edolstra @Profpatsch
 /lib/path.*                 @infinisil @fricklerhandwerk
+/lib/fileset.nix            @infinisil
 
 # Nixpkgs Internals
 /default.nix                                     @Ericson2314
@@ -61,6 +62,7 @@
 /doc/build-aux/pandoc-filters @jtojnar
 /doc/contributing/ @fricklerhandwerk
 /doc/contributing/contributing-to-documentation.chapter.md @jtojnar @fricklerhandwerk
+/doc/functions/fileset.section.md @infinisil
 
 # NixOS Internals
 /nixos/default.nix                                    @infinisil
