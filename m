From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: disable (impure) br shell function nag, install bash/zsh/fish files for the br function
Date: Tue, 11 Aug 2020 19:08:55 +0000
Message-ID: <95209.c672203574@nixpkgs.nixlore.dev>
In-Reply-To: <95209@nixpkgs.nixlore.dev>
References: <95209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95209#issuecomment-672203574
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I've been meaning to do something similar since https://github.com/Canop/broot/issues/265 got resolved with the `BR_INSTALL` env var.

My open question was how to deal with bash/zsh. I wasn't sure if we should wrap `broot` for fish specifically to disable nagging even if the user runs `broot` directly but allow it to nag for bash/zsh, or what. It looks like you're just deferring to "the user has to handle zsh/bash themselves" which seems like probably the most reasonable solution in the absence of any direct shell support for this sort of thing.
