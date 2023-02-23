From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Doc: better comments for lib.runTests
Date: Thu, 23 Feb 2023 09:40:36 +0000
Message-ID: <217818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217818
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Improves doc-comments

As writing unit tests is one of the most important things to ensure stability and feedback when developers break things.
Writing those unit tests is currently not well documented. 

But still we can generate that documentation from doc-comments (as already happening via nixdoc)

This PR improves the documentation of `lib.runTests` to embrace its usage and make it more easier for developers to get started. 

###### Things done

- [x] Tested, documentation rendering:
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217818
base-commit: 1462c1a1a26df63b9dc5388c1ee3da26a5d62b57
