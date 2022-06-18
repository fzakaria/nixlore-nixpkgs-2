From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotags: remove
Date: Sat, 18 Jun 2022 16:48:13 +0000
Message-ID: <176044.c1159513828@nixpkgs.nixlore.dev>
In-Reply-To: <176044@nixpkgs.nixlore.dev>
References: <176044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176044#issuecomment-1159513828
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while doing a nixpkgs review on https://github.com/NixOS/nixpkgs/pull/178158 
I got
 ```
Automatic merge went well; stopped before committing as requested
error: Function called without required argument "gotags" at /home/teto/.cache/nixpkgs-review/pr-178158/nixpkgs/pkgs/applications/editors/vim/plugins/overrides.nix:106, did you mean "ctags", "gflags" or "gogs"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/p8yz74kbcp1nprrcmxkd2qaczr7givwn-nixpkgs-review-2.7.0/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpvspbg81p; }) failed to run, /tmp/tmpvspbg81p was stored inspection
https://github.com/NixOS/nixpkgs/pull/178158 failed to build
$ git worktree prune
```
I've added a commit in that PR to fix it.
