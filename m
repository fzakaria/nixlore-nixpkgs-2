From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadquery: 2.0 -> 2.0.1
Date: Sun, 29 Nov 2020 10:25:55 +0000
Message-ID: <105131.c735371643@nixpkgs.nixlore.dev>
In-Reply-To: <105131@nixpkgs.nixlore.dev>
References: <105131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105131#issuecomment-735371643
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @marcus7070 I'm currently on `nixos-20.09` and would like to stay there, if I understand correctly that means I cannot currently use Nix flakes?

I think you actually can. The 20.09 channel version of `nixUnstable` is: https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/tools/package-management/nix/default.nix#L210, which references commit 79aa7d95183cbe6c0d786965f0dbff414fd1aa67 of NixOS/nix, which seems to have flakes defined: https://github.com/NixOS/nix/tree/79aa7d95183cbe6c0d786965f0dbff414fd1aa67/src/libexpr/flake

So I think you can follow the instructions here: https://nixos.wiki/wiki/Flakes#NixOS

> it might be a good idea to add a deprecation warning somewhere in the metadata for cadquery/cq-editor.

That's a good point. I'm not going to make a PR just for that, but next time I do something to the package I'll add a note in the description.
