From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.arrow
Date: Sun, 02 Jul 2023 08:24:15 +0000
Message-ID: <241026.c1616442018@nixpkgs.nixlore.dev>
In-Reply-To: <241026@nixpkgs.nixlore.dev>
References: <241026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241026#issuecomment-1616442018
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest thing is to try unstable. The nice thing about Nix is that you can revert that change if it's too unstable.

The other possibility that is entirely in your control is to update the package yourself in your own configuration, such as by [overriding a single package](https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs) (in "Pinning an unstable service" section); caveat that I have never tried this myself.

It still could be possible to backport to the 23.05 release branch.
