From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update Haskell package set to Stackage Nightly 2021-01-02 (plus other fixes)
Date: Mon, 04 Jan 2021 07:42:04 +0000
Message-ID: <108252.c753813000@nixpkgs.nixlore.dev>
In-Reply-To: <108252@nixpkgs.nixlore.dev>
References: <108252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108252#issuecomment-753813000
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the `haskell-updates` branch on top of `master` in order to make sure that `haskell-updates` includes https://github.com/NixOS/nixpkgs/pull/108362.

That PR changes `configuration-common.nix`, so I wanted to make sure that someone doesn't change `configuration-common.nix` here in `haskell-updates`, and then there is a merge conflict when @peti goes to merge it in.

---------------------------------------------

This `haskell-updates` branch was originally at commit 32bfa8300d1 before I rebased, and is now at commit 97c61d6ddd4.

@peti If you don't want me to do this in the future, please let me know.
