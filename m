From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Sun, 27 Dec 2020 02:28:18 +0000
Message-ID: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I wasn't in tmux so I don't have the console scrollback to show for it, but `nix-collect-garbage -d` was just failing on my pinebook pro, due to it having no remaining free disk space. I had to go in and delete a random directory from my homedir (same partition as `/nix`).

**To Reproduce**
Steps to reproduce the behavior:
1. Fill up disk
2. Try to `nix-collect-garbage -d` to clear out space from the store.

**Expected behavior**
Maybe `nix` reserves a large-enough file in /nix that it can delete when it needs to, in order to perform GC.

**Metadata**
`nix (Nix) 2.4pre20201201_5a6ddb3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107688
