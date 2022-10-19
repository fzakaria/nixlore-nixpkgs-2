From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell development shells are not very useful
Date: Wed, 19 Oct 2022 12:29:19 +0000
Message-ID: <196753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196753
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix develop nixpkgs#haskellPackages.foo` gives me a shell without cabal, and if I add cabal myself it fails most of the time because of a missing system dependency (`pkg-config`, `zlib`, ...).

cc @sternenseemann @cdepillabout @maralorn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196753
