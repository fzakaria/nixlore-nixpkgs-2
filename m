From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binaryen: use patch from upstream to fix issue with nodejs
Date: Wed, 24 Aug 2022 11:29:07 +0000
Message-ID: <188162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188162
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of nodejs break the build of binaryen.

Tested with

```
$ nix-shell -E "with import ${PWD} {}; mkShell { buildInputs =[ binaryen ] ;}"
```

Fixes #188143

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188162
base-commit: f3dbcef6cea78e22cc5ab19faef0eac01e80d87b
