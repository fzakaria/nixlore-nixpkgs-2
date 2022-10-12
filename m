From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adjust recent attribute deprecations
Date: Wed, 12 Oct 2022 18:40:12 +0000
Message-ID: <195702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195702
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecation first needs a warning, then an error, then a removal, each of which separated by at least one release if not more.

- https://github.com/NixOS/nixpkgs/pull/192870 skips these steps entirely for this release, going straight from not even a warning to removal. This is not acceptable and needs to be reverted.
- https://github.com/NixOS/nixpkgs/pull/192681 skips the warning step and directly throws an error. This is not okay, a warning needs to be thrown first, this PR needs adjustments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195702
