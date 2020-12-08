From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add documentation for emulators feature in cross infra
Date: Tue, 08 Dec 2020 19:03:06 +0000
Message-ID: <106375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106375
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on cross-related PRs I came across emulators introduced by https://github.com/NixOS/nixpkgs/commit/9c8fd412248ad907eee7547b19bf3f7583d2c411.  They seem useful but haven't been documented anywhere. IMO would be a good addition to the cross-compilation section of the manual once #105364 is merged.

As I understand it, some use cases include

- testing cross-built binaries
- allowing cross-building of some packages (especially some compilers and tools) that use cross-compiled binaries at build time

Pinging (author of emulators feature) @matthewbauer, (cross infra maintainer) @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106375
