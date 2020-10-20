From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytop: Add "ytop" to ytop's error message
Date: Tue, 20 Oct 2020 20:05:00 +0000
Message-ID: <101098.c713107585@nixpkgs.nixlore.dev>
In-Reply-To: <101098@nixpkgs.nixlore.dev>
References: <101098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101098#issuecomment-713107585
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #101210 to automatically add attr names, so this mistake can't be made manually any more.
```
$ nix repl
Welcome to Nix version 2.3.7. Type :? for help.

nix-repl> :l .
Added 12609 variables.

nix-repl> ag
«derivation /nix/store/maa4dn0d0jf96n0ir04lcw37l2x19lv6-silver-searcher-2.2.0.drv»

nix-repl> ytop
error: Attribute ytop in <nixpkgs> has been removed; abandoned by upstream. Consider switching to bottom instead

nix-repl> deepin
error: Attribute deepin in <nixpkgs> has been removed; it was a work in progress that has been canceled. See: https://github.com/NixOS/nixpkgs/issues/94870
```
