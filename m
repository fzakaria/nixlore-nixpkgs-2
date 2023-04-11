From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abc-verifier: Why do we use yosyshq's fork of the berkeley-abc/abc repo?
Date: Tue, 11 Apr 2023 00:52:23 +0000
Message-ID: <225659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225659
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The source of [abc-verifier](https://github.com/NixOS/nixpkgs/blob/fd531dee22c9a3d4336cc2da39e8dd905e8f3de4/pkgs/applications/science/logic/abc/default.nix) is taken from https://github.com/yosyshq/abc while `meta.homepage` refers to https://people.eecs.berkeley.edu/~alanmi/abc, which refers to https://github.com/berkeley-abc/abc, which is where yosyshq/abc is forked from.

Why do we use yosyshq/abc instead of berkeley-abc/abc as the source repo for the abc-verifier package?

It used to be berkeley-abc/abc, but was changed without additional explanation in e60175816604387c9fc39539149bc0dc3545ff9f to yosyshq/abc. Both repos seem to be alive, but the latter seems to have diverged a bit from the former. [Fedora](https://packages.fedoraproject.org/pkgs/abc/abc/) and [Debian](https://packages.debian.org/sid/berkeley-abc) seem to use the Berkeley version.

Would it make sense to package the berkeley-abc version again?

### Notify maintainers

@thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225659
