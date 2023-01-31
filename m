From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] CODEOWNERS: add new Rust team members, re-add Rust build support/docs
Date: Tue, 31 Jan 2023 02:22:45 +0000
Message-ID: <213697.patch.8137dfb4351d@nixpkgs.nixlore.dev>
In-Reply-To: <213697@nixpkgs.nixlore.dev>
References: <213697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213697/commits/8137dfb4351d927f316c0fb8906bc81df01a64fe
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8ce6fdf581b191d67c62590ec73a22cbf8797ae8 removed the build support/docs
entries, but per discussion in #213697, we think having multiple members
justifies its readdition.
---
 .github/CODEOWNERS | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index a4a653b175e3..fedcd5d75f63 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -134,7 +134,9 @@
 /pkgs/development/ruby-modules      @marsam
 
 # Rust
-/pkgs/development/compilers/rust @Mic92 @LnL7 @zowoq
+/pkgs/development/compilers/rust @Mic92 @LnL7 @zowoq @winterqt @figsoda
+/pkgs/build-support/rust @zowoq @winterqt @figsoda
+/doc/languages-frameworks/rust.section.md @zowoq @winterqt @figsoda
 
 # C compilers
 /pkgs/development/compilers/gcc @matthewbauer
