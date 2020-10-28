From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Darwin] ruby error on ripgrep install
Date: Wed, 28 Oct 2020 03:02:13 +0000
Message-ID: <101877.c717664890@nixpkgs.nixlore.dev>
In-Reply-To: <101877@nixpkgs.nixlore.dev>
References: <101877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101877#issuecomment-717664890
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, it's a pure duplicate of #101330.

Solved locally by switching to the stable `20.09` nixpkgs release.
```
$ sudo -i
root# nix-channel --add https://nixos.org/channels/nixpkgs-20.09-darwin nixpkgs
root# nix-channel --update
```
