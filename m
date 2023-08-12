From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: public-inbox on nixos-unstable
Date: Sat, 12 Aug 2023 16:00:43 +0000
Message-ID: <248738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248738
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build public-inbox

### Build log

[Hydra - Build 230614444 of job nixos:trunk-combined:nixos.tests.public-inbox.x86_64-linux](https://hydra.nixos.org/build/230614444)

[Hydra - nixos:trunk-combined:nixos.tests.public-inbox.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.public-inbox.x86_64-linux)

### Additional context

- probably introduced by https://github.com/NixOS/nixpkgs/commit/f41621432fbf15ff8f8e51eaa978bf394b171953
- searching for `waiting for IDLE` on the mailing list led to [[PATCH] t/imapd: workaround a Perl 5.36.0 readline regression - Eric Wong](https://public-inbox.org/meta/20230713053918.18118-1-e@80x24.org/), which seems related, although our build seemed to break going from 5.36 to 5.38, so not sure
- skipping this test might be the easiest route

### Notify maintainers

@alyssais @julm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248738
