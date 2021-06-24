From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28: flicker present (extra redraws?) on darwin, not on homebrew
Date: Thu, 24 Jun 2021 04:07:03 +0000
Message-ID: <109997.c867318377@nixpkgs.nixlore.dev>
In-Reply-To: <109997@nixpkgs.nixlore.dev>
References: <109997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109997#issuecomment-867318377
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to inform this thread that I have tested a fix by modifying the CFLAG [here](https://github.com/sagittaros/emacs-osx/blob/5843cc1e1a09e2328fb168678fc7a1f1802efab4/emacs-overlay.nix#L32)
> 
> It has been discussed on [reddit](https://www.reddit.com/r/emacs/comments/n0w8w3/prebuild_emacs_for_macos_on_nix/) for posterity.

We removed that flag in https://github.com/NixOS/nixpkgs/commit/5efbcf8d7eef8a6380dafb9fbfb6420b1e051da9. Is that enough to fix things, or is 101200 necessary?
