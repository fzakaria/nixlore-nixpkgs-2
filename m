From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam-run is unfree, but needed to run random binaries
Date: Thu, 31 Aug 2023 13:16:33 +0000
Message-ID: <252568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252568
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`steam-run` is often recommended to run random binaries on NixOS, but it is unfree. That harms the claim that NixOS is open source.

We should provide a way to run random binaries on NixOS like people used from other distributions, that does not involve unfree packages. We should document that in a way new users find it when needed and don't have the experience that NixOS is broken.

This point was brought up in a discussion on the Fediverse: 

>any dynamically linked binary that's not specifically packaged for NixOS needs steam-run (non-free!!) How did this ever become normal?

([source](https://chaos.social/@hut/110984165026142895))

### Steps to reproduce

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=steam-run

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252568
