From: "inscapist" <inscapist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28: flicker present (extra redraws?) on darwin, not on homebrew
Date: Fri, 30 Apr 2021 15:27:28 +0000
Message-ID: <109997.c830174521@nixpkgs.nixlore.dev>
In-Reply-To: <109997@nixpkgs.nixlore.dev>
References: <109997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109997#issuecomment-830174521
X-GitHub-Login: inscapist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to inform this thread that I have tested a fix by modifying the CFLAG [here](https://github.com/sagittaros/emacs-osx/blob/5843cc1e1a09e2328fb168678fc7a1f1802efab4/emacs-overlay.nix#L32)

It has been discussed on [reddit](https://www.reddit.com/r/emacs/comments/n0w8w3/prebuild_emacs_for_macos_on_nix/) for posterity.
