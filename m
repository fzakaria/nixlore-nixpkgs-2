From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 32.0.1 -> 32.1.0
Date: Sat, 25 Mar 2023 20:32:49 +0000
Message-ID: <223120.c1483915975@nixpkgs.nixlore.dev>
In-Reply-To: <223120@nixpkgs.nixlore.dev>
References: <223120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223120#issuecomment-1483915975
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird

```
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$ nix run nixpkgs#nixpkgs-review -- pr 223120 
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/223120/head:refs/nixpkgs-review/1
$ git worktree add /home/lucasew/.cache/nixpkgs-review/pr-223120-3/nixpkgs 89b16f1c938f557a524bcacdcbf024cf13157923
Preparing worktree (detached HEAD 89b16f1c938)
Updating files: 100% (34072/34072), done.
HEAD is now at 89b16f1c938 Merge pull request #223096 from r-ryantm/auto-update/pdns-recursor
$ git merge --no-commit --no-ff a9b14a5caf975afd75a9b881bce3285951043a67
Automatic merge went well; stopped before committing as requested

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/223120

1 package marked as broken and skipped:
palemoon

$ /nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix-shell /home/lucasew/.cache/nixpkgs-review/pr-223120-3/shell.nix
```

Edit: ah, it's because of python2.x.

Edit 2: this build is long to run on my laptop and my PC is not available rn, I will run it monday.
