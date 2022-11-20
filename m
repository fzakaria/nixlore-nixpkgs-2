From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Installation-cd: Remove libsForQt5.full
Date: Sun, 20 Nov 2022 00:28:58 +0000
Message-ID: <201991.c1321000371@nixpkgs.nixlore.dev>
In-Reply-To: <201991@nixpkgs.nixlore.dev>
References: <201991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201991#issuecomment-1321000371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that's surprising.

I'm now getting this, which is baffling. Oh, it's trying to build for i686-linux :see_no_evil: 

```
❯ nom-build release-combined.nix -A nixos.iso_gnome
error: Package ‘firefox-107.0’ in /home/hexa/git/nixos/master/pkgs/applications/networking/browsers/firefox/wrapper.nix:404 is marked as broken, refusing to evaluate.
