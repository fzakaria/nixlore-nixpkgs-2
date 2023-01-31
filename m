From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/teams: add figsoda, tjni, and winter to rust
Date: Tue, 31 Jan 2023 02:22:43 +0000
Message-ID: <213697.patch.ba0824c2f2e7@nixpkgs.nixlore.dev>
In-Reply-To: <213697@nixpkgs.nixlore.dev>
References: <213697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213697/commits/ba0824c2f2e74d8776695a4be37a586d07b6d23f
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three of us have been involved in most Rust-related PRs for a bit
now, so I think it makes sense to add us to the team.
---
 maintainers/team-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index b813948db1d6..cd01244827f1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -699,8 +699,11 @@ with lib.maintainers; {
   rust = {
     members = [
       andir
+      figsoda
       lnl7
       mic92
+      tjni
+      winter
       zowoq
     ];
     scope = "Maintain the Rust compiler toolchain and nixpkgs integration.";
