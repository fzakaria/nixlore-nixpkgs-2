From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix NixOS cross compilation: Revert "[nix-update-cpan] perlPackages.HTTPDaemon: 6.01 -> 6.12"
Date: Wed, 27 Jan 2021 02:15:53 +0000
Message-ID: <110908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110908
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent perl modules bump triggered #66741 more globally and [broke NixOS cross-compilation](https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-763277042). Reverting the HTTPDaemon bump seems to fix NixOS compilation, but doesn't address the underlying cause.

Since I'm no expert in Perl and the original issue hasn't been fixed in over a year and a half I'm proposing a revert until the issue can be resolved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110908
base-commit: 0f779d50b17008d9e7c90a8f2add0ae9d7c05c88
