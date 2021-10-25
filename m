From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: add instructions to rename a package
Date: Mon, 25 Oct 2021 16:48:18 +0000
Message-ID: <142873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142873
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

how to handle a renamed package?

currently there are examples in nixpkgs that add an alias, but also throw an error with "was renamed to X"

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L53

which is better UX? maybe it should work like options aliases? (warn on rebuild)

when there is a consensus, i can document it, as done with https://github.com/NixOS/nixpkgs/pull/116475 (but feel free to grab the task if you like)

### Steps to reproduce

this topic came up in https://github.com/NixOS/nixpkgs/pull/141264#discussion_r735763219

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142873
