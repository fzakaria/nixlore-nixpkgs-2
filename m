From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadquery: 2.0 -> 2.0.1
Date: Sat, 28 Nov 2020 18:57:19 +0000
Message-ID: <105131.c735276650@nixpkgs.nixlore.dev>
In-Reply-To: <105131@nixpkgs.nixlore.dev>
References: <105131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105131#issuecomment-735276650
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcus7070 I'm currently on `nixos-20.09` and would like to stay there, if I understand correctly that means I cannot currently use Nix flakes?

In terms of UX, it is a bit unfortunate to find a package that seems perfect, then realize its outdated and essentially EOL'd in the repository. If/when flakes are usable in all cases, it's still somewhat annoying to learn about one mechanism of doing things (nixpkgs) and then realize that the one you really needed was another one (flakes), so it might be a good idea to add a deprecation warning somewhere in the metadata for cadquery/cq-editor.

@jonringer thanks, that seems like a comprehensive resource for updating packages, but in this case it is rather the sheer amount of dependencies and network effects that need to be added/updated that constitute the problem (both for me, being new to Nix in general, and to @marcus7070, the current maintainer).
