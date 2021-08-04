From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maker-panel: init at 0.12.4
Date: Wed, 04 Aug 2021 21:07:09 +0000
Message-ID: <132699.c892974441@nixpkgs.nixlore.dev>
In-Reply-To: <132699@nixpkgs.nixlore.dev>
References: <132699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132699#issuecomment-892974441
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 132699"` on 64-bit linux:

```
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-132699-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
maker-panel (init at 0.12.4)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/xxx/.cache/nixpkgs-review/pr-132699-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/132699

1 package built:
maker-panel

$ nix-shell /home/xxx/.cache/nixpkgs-review/pr-132699-1/shell.nix

```
