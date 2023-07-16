From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python-sourcery + VS Code extension
Date: Sun, 16 Jul 2023 07:33:41 +0000
Message-ID: <243774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243774
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Automatically review and improve your Python code.

**Metadata**

* homepage URL: https://sourcery.ai/
* source URL: https://github.com/sourcery-ai/sourcery
* license: mit
* platforms: unix, linux, darwin

**Analysis**

Naively installing the package with python works, but at runtime this error is shown

```
/home/fps/lg/.venv/lib/python3.10/site-packages/sourcery/sourcery: error while loading shared libraries: libcrypt.so.1: cannot open shared object file: No such file or directory
```

most likely because it is a generic linux binary and we need to patchelf it. Is this analysis correct?

**Pointers**

Ideally the associated VS Code [extension](https://marketplace.visualstudio.com/items?itemName=sourcery.sourcery) should be available as well. Related PR is [#141772](https://github.com/NixOS/nixpkgs/pull/141772).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243774
