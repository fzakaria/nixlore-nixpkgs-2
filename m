From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [denydeps] Add `nativeBuildInputs` to `disallowedRequisites` or `disallowedReferences` by default
Date: Wed, 04 Aug 2021 09:08:29 +0000
Message-ID: <132637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Build tools should not become part of the output. We could enforce this by default.

The same applies to `depsBuildBuild` and `depsBuildTarget`, which is to say, all `depsBuild*`, which `nativeBuildInputs` is also part of.

This rule will prevent accidental oversized closures.

This precise idea did not have an issue yet. I've heard it mentioned at times and I figured https://github.com/NixOS/nixpkgs/issues/15004#issuecomment-332352833 was worth promoting to a full issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132637
