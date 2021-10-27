From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Nixos manual: nixos-rebuild switch to clear boot entries
Date: Wed, 27 Oct 2021 21:37:05 +0000
Message-ID: <143230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143230
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `nixos-rebuild` command has multiple subcommands, and not each of
them would fix the problem of a large `/boot` partition, so let’s be
more precise here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143230
base-commit: 7f3494b3436bbedf8bb9cfe157871e8c1d398225
