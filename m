From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debugging NixOS tests
Date: Wed, 02 Jun 2021 10:36:33 +0000
Message-ID: <125359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125359
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two years ago we have reverted a change that [gave us a way to enter a VM part of a test](https://github.com/NixOS/nixpkgs/pull/47418) due to issues on Hydra.

While there's [a way to get into the python session for the test script](https://nixos.org/manual/nixos/stable/index.html#sec-running-nixos-tests-interactively), it's clumsy to do any kind of real inspection as one would in a terminal.

Maybe there's a way to have a function that hands out the serial terminal port that the driver is using?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125359
