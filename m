From: "meebey" <meebey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/builders/images/dockertools: improve shadowSetup example
Date: Sun, 05 Jun 2022 01:47:58 +0000
Message-ID: <176324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176324
X-GitHub-Login: meebey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example snippet will fail with this error as it is not self contained and
assumes `shadowSetup` was given:

    $ nix-build docker-image.nix
    error: undefined variable 'shadowSetup' at docker-image.nix:20:7

Instead use the full reference to `shadowSetup` in the example so it will work
as stated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176324
base-commit: f910bc55af53a0e7f5a8606be882f37eb514ac23
