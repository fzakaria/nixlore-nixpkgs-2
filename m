From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 19:44:24 +0000
Message-ID: <253711.c1710682517@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1710682517
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mxmlnkn Do you have any cachix sources? Build is basically instantaneous for me. Thanks for breaking it up by package though

Probably not? I installed Nix on Ubuntu as a single-user install as documented on https://nixos.org/download and then simply got to work. Then again, with some really quick googling I failed to find instructions to set up an existing cache/repository and only found the statement that a [cache should be used automatically](https://cache.nixos.org/).

Edit: I forgot to rebase onto [nixpkgs-unstable](https://releases.nixos.org/nixpkgs/nixpkgs-23.11pre523160.efd23a1c9ae8/git-revision) because I wanted to keep the force-push changes minimal. And [one](https://github.com/NixOS/nixpkgs/commit/de42a231a4ec05c9c5d28d6db85010f8021e28e9) of the commits since then touched LLVM. That might explain why the cache didn't work for that.
