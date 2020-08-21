From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fzf: Make sure that perl path is valid
Date: Fri, 21 Aug 2020 20:36:37 +0000
Message-ID: <95930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95930
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since https://github.com/NixOS/nixpkgs/pull/91213, fzf's history widget complains about a missing perl. This fixes it by having fzf depend on perl

Ping @zowoq @filalex77 @Ma27 

###### Things done

- [x] Made sure this builds on Linux
- [x] Made sure the `Ctrl-R` command in zsh works again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95930
base-commit: cf7a15a482174f80cdb69a6e365344be5889d94d
