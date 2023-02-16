From: "bheesham" <bheesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dht: 0.25 -> 0.27
Date: Thu, 16 Feb 2023 05:13:16 +0000
Message-ID: <216591.c1432523672@nixpkgs.nixlore.dev>
In-Reply-To: <216591@nixpkgs.nixlore.dev>
References: <216591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216591#issuecomment-1432523672
X-GitHub-Login: bheesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output from `nixpkgs-review`:

```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/bheesham/.cache/nixpkgs-review/rev-40ea49cc96ed9f5b2dc0f1c91d697ead8538e034/nixpkgs 063272c0d839f614d574af5d97338f185a430876
Preparing worktree (detached HEAD 063272c0d83)
Updating files: 100% (33623/33623), done.
HEAD is now at 063272c0d83 terraform-providers.tencentcloud: 1.79.9 → 1.79.10
$ nix-env --option system x86_64-linux -f /home/bheesham/.cache/nixpkgs-review/rev-40ea49cc96ed9f5b2dc0f1c91d697ead8538e034/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 40ea49cc96ed9f5b2dc0f1c91d697ead8538e034
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/bheesham/.cache/nixpkgs-review/rev-40ea49cc96ed9f5b2dc0f1c91d697ead8538e034/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
7 packages updated:
dht (0.25 → 0.27) fragments torrential transmission transmission transmission transmission

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/bheesham/.cache/nixpkgs-review/rev-40ea49cc96ed9f5b2dc0f1c91d697ead8538e034/build.nix
7 packages built:
dht fragments libtransmission torrential transmission transmission-gtk transmission-qt

$ /nix/store/nnznavnhyli08264apz6lanbjza48si1-nix-2.13.2/bin/nix-shell /home/bheesham/.cache/nixpkgs-review/rev-40ea49cc96ed9f5b2dc0f1c91d697ead8538e034/shell.nix
```
