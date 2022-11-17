From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: add missing dependencies of pacman-key
Date: Thu, 17 Nov 2022 21:47:02 +0000
Message-ID: <201584.r1185142163@nixpkgs.nixlore.dev>
In-Reply-To: <201584@nixpkgs.nixlore.dev>
References: <201584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201584#pullrequestreview-1185142163
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
[nix-shell:~/.cache/nixpkgs-review/pr-201584]$ ./results/pacman/bin/pacman-key -V
pacman-key (pacman) 6.0.2
Copyright (c) 2010-2021 Pacman Development Team <pacman-dev@archlinux.org>.

This is free software; see the source for copying conditions.
There is NO WARRANTY, to the extent permitted by law.
```
I can see that the paths were correctly added to the `pacman-key`'s script, I'll trust you that it was broken before...

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
