From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.72.0 -> 0.73.0
Date: Thu, 25 Jun 2020 14:40:44 +0000
Message-ID: <91491.r437563674@nixpkgs.nixlore.dev>
In-Reply-To: <91491@nixpkgs.nixlore.dev>
References: <91491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91491#pullrequestreview-437563674
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
 $ nixpkgs-review pr 91491
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/91491/head:refs/nixpkgs-review/1
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 593 bytes | 593.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
 + bda6ab59943...dcd48593e84 refs/pull/91491/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-91491/nixpkgs 06f0a0fc27f7c633ae58ff68ccd3bb8b9f0b301f
Preparing worktree (detached HEAD 06f0a0fc27f)
HEAD is now at 06f0a0fc27f linux: 5.7.5 -> 5.7.6
$ git merge --no-commit dcd48593e845c1565251ca9fd2aa43891f2b3748
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-91491/build.nix
[4 built, 2 copied (5.0 MiB), 1.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/91491
1 package built:
hugo

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-91491/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-91491]$ ./results/hugo/bin/hugo version
Hugo Static Site Generator v0.73.0/extended linux/amd64 BuildDate: unknown
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
