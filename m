From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: nixos-rebuild test suite
Date: Wed, 23 Mar 2022 10:07:44 +0000
Message-ID: <165426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165426
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d like to change nixos-rebuild to python at one point, because the complexity of the shell script has gone out of bounds, and there is no good way of refactoring bash scripts in a rigorous way.

The first step towards that is building a strong test suite which captures many (if not most) of the current branching.

The strategy here is to instrument nixos-rebuild to print json-strings, which can be read by the test suite and matched on.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165426
base-commit: a42d192031e6fd65f9bbe46ce6d35cf33730454d
