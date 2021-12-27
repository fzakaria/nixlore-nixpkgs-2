From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] CONTRIBUTING.md: add optional commit breakage footer
Date: Mon, 27 Dec 2021 17:45:47 +0000
Message-ID: <152358.patch.de8d15699617@nixpkgs.nixlore.dev>
In-Reply-To: <152358@nixpkgs.nixlore.dev>
References: <152358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152358/commits/de8d156996172d5b0c36d8434b067f63c7e58c7d
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index e3a18c6e7eb4..28f9933d3e84 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -17,6 +17,8 @@ under the terms of [COPYING](COPYING), which is an MIT-like license.
   (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
 
   (Motivation for change. Additional information.)
+
+  (breaks things: <A brief description of what breakage is introduced.>)
   ```
 
   For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
