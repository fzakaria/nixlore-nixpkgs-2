From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: integrate macport into generic drv
Date: Tue, 18 Jan 2022 08:19:52 +0000
Message-ID: <155360.c1015169807@nixpkgs.nixlore.dev>
In-Reply-To: <155360@nixpkgs.nixlore.dev>
References: <155360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155360#issuecomment-1015169807
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cedille

  5 packages failed to build:

- agda
- macvim
- python310Packages.notmuch
- python310Packages.pycflow2dot
- vimacs

  22 packages built:

- aerc
- afew
- auctex
- cask
- cflow
- cscope
- emacs
- emacs-nox
- emacsMacport
- framac
- lieer
- mozart2
- mu
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- pycflow2dot (python39Packages.pycflow2dot)
- pydb
- python39Packages.notmuch
- rtags
- why3

The Agda build was killed manually because it takes so long. The other failures were already broken.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cedille

  2 packages failed to build:

- alot
- gcl_2_6_13_pre

  31 packages built:

- aerc
- afew
- agda
- astroid
- auctex
- cask
- cflow
- cscope
- emacs
- emacs-nox
- framac
- gcl
- i3status-rust
- idutils
- lieer
- meli
- mozart2
- mozart2-binary
- mu
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- pycflow2dot (python39Packages.pycflow2dot)
- pydb
- python310Packages.notmuch
- python310Packages.pycflow2dot
- python39Packages.notmuch
- rtags
- supercollider_scel
- why3
