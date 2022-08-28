From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sun, 28 Aug 2022 10:02:00 +0000
Message-ID: <149241.c1229423202@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1229423202
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, through the NixOS Discord NobbZ showed me a way to handle this easier while not having to keep updating your own `nixpkgs`-fork. You basically disable the original `luksroot` module and reinstall your own, while keeping up to date with the official nixos stable channels.

I followed this tutorial: https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules
My demo config is here: https://keybase.pub/peterwilli/NixOS%20Shared%20Stuff/desktop/configuration.nix

I'm currently rebuilding it'll take a while, but I think it'll work.
