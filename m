From: "Noah-Wagner" <Noah-Wagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: refactor to load from GitHub instead of archives
Date: Wed, 21 Jul 2021 16:36:53 +0000
Message-ID: <130958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130958
X-GitHub-Login: Noah-Wagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Load Strongswan from GitHub instead of accessing archives from Strongswan's website. It seem desirable to depend upon a tagged release on GitHub instead of pulling down archives.

Additional build inputs were added until the Nix build completed successfully.

###### Things done

Built on both NixOS and non-Nix flavor of Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130958
base-commit: 455712841c00c0637f744396c0fe2c609b5364e1
