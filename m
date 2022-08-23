From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename packages to lower case?
Date: Tue, 23 Aug 2022 11:07:01 +0000
Message-ID: <188001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

- We have only ~65 packages that start with an uppercase letter
- OfBorg is case sensitive when it comes to matching commit prefixes to package names.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Review a PR for a capital letter package, such as https://github.com/NixOS/nixpkgs/pull/187887
2. OfBorg does not build it automatically (or run the tests)

Alternate steps:

1. Write a package
2. Assume that all package names are lower case. `grpc` is.
3. `SDL` isn't.

### Expected behavior

Consistent naming, automatic CI.

### Screenshots


### Additional context

This should be policy or not be done at all.
It should only affect the top level package set. (all-packages)
Other package sets, such as the language-specific ones have their own conventions and requirements.

### Notify maintainers

I think @SuperSandro2000 or @siraben might be interested?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188001
