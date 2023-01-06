From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: base installed tools should not be wrapped
Date: Fri, 06 Jan 2023 20:42:58 +0000
Message-ID: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is unreasonable amounts of work to add those packages to all packages that require them. The simpler and better to maintain solution for nixpkgs maintainers is to add those packages on systems that do not ship them.

> And PATH has a size limit. It cannot be expanded indefinitely and if every program adds the same or similar entries without deduping them some badly written programs will crash.

_Originally posted by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1063508244_

this notion of "not wrapping base tools" is novel, and does not appear documented in the manual or other nixpkgs usage. should we add something so that other maintainers are not also confused?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209374
