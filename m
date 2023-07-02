From: "thanasisn" <thanasisn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.arrow
Date: Sun, 02 Jul 2023 08:58:16 +0000
Message-ID: <241026.c1616485684@nixpkgs.nixlore.dev>
In-Reply-To: <241026@nixpkgs.nixlore.dev>
References: <241026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241026#issuecomment-1616485684
X-GitHub-Login: thanasisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The easiest thing is to try unstable. The nice thing about Nix is that you can revert that change if it's too unstable.

You mean to try just the unstable package or the whole unstable NixOS?
I love the revert feature, If I manage to make all of my system work, I may leave Debian as a desktop.


> The other possibility that is entirely in your control is to update the package yourself in your own configuration, such as by [overriding a single package](https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs) (in "Pinning an unstable service" section); caveat that I have never tried this myself.

I just starting playing with the nix way, I would like to try it, and learn, but it took me some days just to understand the proper way to setup R, so I am not very keen to go that way.

> It still could be possible to backport to the 23.05 release branch.

If I accomplish the private package config, I probably can send a fix to the repo.
