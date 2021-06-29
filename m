From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Tue, 29 Jun 2021 18:15:12 +0000
Message-ID: <128649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The unstable nix completions work very well. Unfortunately, zsh users have so far been left to fend for themselves when it comes to getting them working. This fixes the situation by ~~bumping `nixUnstable` to a commit with the working zsh completion script, and~~ cleaning up a conflict with `nixStable` and `nix-zsh-completions`.

###### Things done

Tested on my local NixOS machine and it works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128649
base-commit: 2828164c23a445a7056c6e5ea21274e7b77dcac8
