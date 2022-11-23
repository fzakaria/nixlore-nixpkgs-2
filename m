From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patroni NixOS tests time out
Date: Wed, 23 Nov 2022 00:59:19 +0000
Message-ID: <202459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202459
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NixOS test for patroni time out on hydra, unnecessarily delaying the channel by about 9 hours.

### Steps To Reproduce
e.g.
https://hydra.nixos.org/build/199759381
https://hydra.nixos.org/build/199760600

### Expected behavior
Tests should finish promptly or fail, not stall the channel.

### Notify maintainers
@phfroidmont 

### Metadata
Happens on both nixos-22.11 and nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202459
