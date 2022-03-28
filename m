From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] adapt semantics of autopatchelfHook for single files
Date: Mon, 28 Mar 2022 17:46:02 +0000
Message-ID: <166118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166118
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a mass rebuild change for binary packages, albeit it will end up in a no-op (wishing for ca-derivations here).

Follow up of https://github.com/NixOS/nixpkgs/pull/149731. I think the fix is sufficiently small and innocuous, but could help a second look.

Fixes #166086.

/cc @Mic92 @aszlig @Ericson2314 @Artturin as a followup of the initial rewrite.
/cc @felschr for your opinion, and for testing if it indeed works ;-).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166118
base-commit: 80d8655c15055472f0118a877351085cc22c1e92
