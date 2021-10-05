From: "mikesol" <mikesol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation's copy-and-paste-able snippets have a dollar sign, which means that pasting them into the terminal does not work
Date: Tue, 05 Oct 2021 13:40:53 +0000
Message-ID: <140617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140617
X-GitHub-Login: mikesol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Most of the documentation's snippets (ie on https://nixos.org/manual/nix/unstable/introduction.html) have a `$` sign before the command, which makes them not work when copied and pasted. It would be helpful to either remove the copy-and-paste feature _or_ remove the dollar sign.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Navigate to the documentation.
2. Copy a snippet and paste it into the command line (ie the getting-started snippet with the curl request.
3. It won't work.

### Expected behavior
I would expect that, when copy-and-paste is an option in documentation, the copy-and-paste-able snippet would work when pasted.

If there's consensus around how to fix this and the issue seems valid, I'm happy to make a documentation PR to implement. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140617
