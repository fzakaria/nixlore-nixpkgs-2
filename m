From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 18:38:24 +0000
Message-ID: <209870.c1472549440@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472549440
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `babel` issues shown on Hydra should be addressed by [a9b7d73](https://github.com/NixOS/nixpkgs/commit/a9b7d738fc1437f8d796607ed31093921685b2b4) (in `staging` branch currently ).

Well rebasing on latest staging took us from "all aarch64 fail, all x86 pass" to ~the exact opposite.~ "all aarch64 fail, all x86 *timed out* (??)"

:sigh:

@vcunat, is there a way I can poke Hydra to re-eval (but not build) a jobset and let me download the `.drv`?  I have plenty of builders but I don't have my own Hydra.  It's always been a bit frustrating that you can't do the `nix-instantiate` part of what Hydra does with a simple command at terminal.
