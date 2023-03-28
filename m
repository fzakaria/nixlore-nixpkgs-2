From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 28 Mar 2023 21:35:53 +0000
Message-ID: <209870.c1487625275@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1487625275
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's merge soon #223562

> I think you want to remove this before we land it.

@vcunat, is it okay for me to merge this PR at 4b2dc7fce474721d09bf62d96b7a463d71872202?

In other words, drop the last two commits and then immediately merge.

Edit: I just don't want Hydra to start a new run of the jobset with the workarounds missing, since that jobset will fail.  If there is some way to prevent Hydra from spawning a new jobset let me know.
