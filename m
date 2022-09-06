From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Tue, 06 Sep 2022 06:52:43 +0000
Message-ID: <163568.c1237730632@nixpkgs.nixlore.dev>
In-Reply-To: <163568@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#issuecomment-1237730632
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails for me
```
Auto-merging pkgs/top-level/all-packages.nix
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
error: Function called without required argument "pytorch" at /home/onny/.cache/nixpkgs-review/pr-163568-1/nixpkgs/pkgs/development/python-modules/piano-transcription-inference/default.nix:10, did you mean "torch"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/migyqw96w36hb22cyh5sjv07l6khnd4f-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpqafq6576; }) failed to run, /tmp/tmpqafq6576 was stored inspection
https://github.com/NixOS/nixpkgs/pull/163568 failed to build
$ git worktree prune
```
I guess pytorch got renamed to torch? https://github.com/NixOS/nixpkgs/commit/9b183572a7789cd3b271af38ca1ca7245801e9af
