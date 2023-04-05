From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/teams: set githubTeams for rust
Date: Wed, 05 Apr 2023 05:37:42 +0000
Message-ID: <224775.patch.f3e62ad4e426@nixpkgs.nixlore.dev>
In-Reply-To: <224775@nixpkgs.nixlore.dev>
References: <224775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224775/commits/f3e62ad4e426c676896fe091cefac2ba793dc809
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 50fef42adebd..7fc9f629e904 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -726,6 +726,9 @@ with lib.maintainers; {
       winter
       zowoq
     ];
+    githubTeams = [
+      "rust"
+    ];
     scope = "Maintain the Rust compiler toolchain and nixpkgs integration.";
     shortName = "Rust";
     enableFeatureFreezePing = true;
