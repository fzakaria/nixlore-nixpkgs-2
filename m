From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway test flaky, blocks channel updates
Date: Mon, 19 Jun 2023 19:58:04 +0000
Message-ID: <238642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238642
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the sway test is flaky, both because ocr itself seems to flaky *and* because ocr seems to be very slow.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `nixosTests.sway` a couple times, we haven't gotten it to work even once

### Additional context

this seems to be blocking nixos-unstable channel updates. there are a number of timeouts in the hydra build logs that we can very clearly attribute to either ocr not working, or ocr timing out because it gets only one shot at finding the gpg prompt (and if that fails, loops forever on the empty desktop).

### Notify maintainers

@primeos @Synthetica9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238642
