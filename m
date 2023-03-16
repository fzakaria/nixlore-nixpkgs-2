From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 19:46:55 +0000
Message-ID: <209870.c1472644999@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472644999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's only specially handled by hydra.

Wat.

>  Maybe I'm missing your point?

The "reproduce locally" script you get from Hydra sets a bunch of weird parameters that are not explained anywhere, like `revCount`.  This means that the `nix repl nixos/release-small.nix` doesn't give you the same `drvHash` that Hydra uses, so you aren't really evaluating the same thing.
