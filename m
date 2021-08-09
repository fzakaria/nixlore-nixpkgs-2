From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 90.0.2 -> 91.0; firefox-esr-91: init at 91.0esr; firefox-bin: 90.0.2 -> 91.0
Date: Mon, 09 Aug 2021 10:05:26 +0000
Message-ID: <133245.c895100609@nixpkgs.nixlore.dev>
In-Reply-To: <133245@nixpkgs.nixlore.dev>
References: <133245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133245#issuecomment-895100609
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 Tried to use the firefox-bin updateScript but failed:

```
❯ nix-shell maintainers/scripts/update.nix --argstr package firefox-bin-unwrapped
error: anonymous function at /home/hexa/git/nixos/master/pkgs/applications/networking/browsers/firefox-bin/update.nix:1:1 called without required argument 'name', at /home/hexa/git/nixos/master/pkgs/applications/networking/browsers/firefox-bin/default.nix:189:27
(use '--show-trace' to show detailed location information)
```
